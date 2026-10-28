From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Wed, 28 Oct 2026 23:42:40 +0000
Message-ID: <575786.c6483654076@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#issuecomment-6483654076
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575786`
Commit: `1ff2cc5ee4f82ebd6f2ecb0201d205c2c3edcf28`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- mcp-nixos
- ha-mcp
- music-assistant
- python313Packages.mmcv
- python314Packages.mmcv

  ✅ 110 packages built:

- agentsploit
- pentestgpt
- gpt-cli
- python313Packages.anthropic
- python313Packages.chatlas
- langgraph-cli
- minuspod
- litellm
- mlflow-server
- python313Packages.instructor
- lasuite-meet
- python313Packages.databricks-sdk
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- lasuite-drive
- newelle
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-ollama
- python313Packages.langchain-mongodb
- lasuite-docs
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-text-splitters
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.langsmith
- python313Packages.langchain-perplexity
- python313Packages.llm-anthropic
- python313Packages.daft
- python313Packages.mlflow-tracing
- python313Packages.great-tables
- python313Packages.mlflow-skinny
- python313Packages.nemo-relay
- python313Packages.langchain-aws
- python313Packages.mlflow
- python313Packages.sphinx-llm
- python313Packages.sagemaker-mlflow
- python313Packages.langchain-groq
- python314Packages.anthropic
- python314Packages.chatlas
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.langchain-google-genai
- python313Packages.outlines
- python313Packages.langchain-classic
- python313Packages.shiny
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.databricks-sdk
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.great-tables
- python314Packages.langchain-deepseek
- python314Packages.langchain-groq
- python314Packages.langchain-google-genai
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python313Packages.mmengine
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.daft
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-cli
- python314Packages.langsmith
- python314Packages.langgraph-store-mongodb
- python314Packages.langchain-sail
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.llm-anthropic
- python313Packages.langchain-mistralai
- python313Packages.torchrl
- python313Packages.langchain-tests
- python314Packages.mlflow
- python314Packages.instructor
- python314Packages.sphinx-llm
- python313Packages.kserve
- python314Packages.langchain-anthropic
- python313Packages.vllm
- python314Packages.langchain-huggingface
- python314Packages.langchain
- python314Packages.langchain-fireworks
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.shiny
- vllm

---

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
