# 使用官方轻量级 Go 镜像作为基础镜像
FROM golang:1.19-alpine

# 设置全局工作目录
WORKDIR /app

# 禁用 CGO 以避免需要 GCC 编译器
ENV CGO_ENABLED=0

# 拷贝当前目录下的所有文件到工作目录（包括隐藏的 .git 文件夹）
COPY . .

# 下载依赖项并清理不必要的缓存
RUN go mod download

# 默认在容器启动时运行所有单元测试
CMD ["go", "test", "-v", "./..."]
