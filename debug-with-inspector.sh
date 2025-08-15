#!/bin/bash

# GitLab MCP Server 调试脚本
# 使用 MCP Inspector 来调试和测试服务器

echo "🔍 启动 MCP Inspector 调试 GitLab MCP Server..."
echo "📝 这将打开一个Web界面，你可以在其中测试MCP工具"
echo ""
echo "🌐 Inspector将在浏览器中打开，通常地址是: http://localhost:5173"
echo "📋 你可以在Inspector中测试以下工具:"
echo "   - trigger_pipeline: 触发流水线"
echo "   - get_pipeline_status: 获取流水线状态"
echo "   - list_pipelines: 列出流水线"
echo "   - get_pipeline_jobs: 获取流水线作业"
echo "   - cancel_pipeline: 取消流水线"
echo ""
echo "⚠️  注意: 你需要提供真实的GitLab URL、项目ID和访问令牌来测试"
echo ""
echo "🚀 启动Inspector..."
echo ""

# 检查是否安装了 @modelcontextprotocol/inspector
if ! command -v npx &> /dev/null; then
    echo "❌ 错误: 需要安装 Node.js 和 npx"
    exit 1
fi

# 确保项目已构建
if [ ! -f "dist/index.js" ]; then
    echo "📦 构建项目..."
    yarn build
fi

# 启动 MCP Inspector
npx @modelcontextprotocol/inspector node dist/index.js