#每次开始前运行（重置环境）
Sys.setenv(LANGUAGE='en')#设置报错为英文，便于debug
options(stringsAsFactors = F)
rm(list =ls())

#设置路径
setwd("F:/research/202506/fear")

# 加载必要的包
library(readr)
library(openxlsx)

# 读取 Mplus 输出文件
output_text <- readLines("F:/research/202506/fear/fear3.txt")

# 去掉每一行中的 "X....." 部分，使用正则表达式
output_cleaned <- gsub("X\\.\\.\\.\\.\\.\\.", "", output_text)

# 将每行拆分为数字并转换为数值型数据
output_data <- t(sapply(output_cleaned, function(x) as.numeric(strsplit(x, "\\s+")[[1]])))

# 转换为数据框
output_df <- as.data.frame(output_data)

# 查看数据框的前几行
head(output_df)

# 保存为 CSV 格式
write.csv(output_df, "F:/research/202506/fear/fear3_cleaned.csv", row.names = FALSE)

# 或者保存为 Excel 格式
library(openxlsx)
write.xlsx(output_df, "F:/research/202506/fear/fear3_cleaned.xlsx")
