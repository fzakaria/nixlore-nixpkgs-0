From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-protocol: 0.0.20 -> 0.0.21
Date: Mon, 16 Nov 2026 19:56:58 +0000
Message-ID: <588726.c6927520848@nixpkgs.nixlore.dev>
In-Reply-To: <588726@nixpkgs.nixlore.dev>
References: <588726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588726#issuecomment-6927520848
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588726 --checkout commit`
Commit: `a356b8945b8da0fe994ebae1016621f8ed141e4a`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  ✅ 91 packages built:

- langgraph-cli
- python313Packages.databricks-sdk
- mlflow-server
- python313Packages.great-tables
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-chroma
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.langchain
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.langchain-fireworks
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-protocol
- python313Packages.langchain-sail
- python313Packages.langchain-tests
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
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.daft
- python313Packages.nemo-relay
- python313Packages.sagemaker-mlflow
- python313Packages.shiny
- python313Packages.sphinx-llm
- python313Packages.langchain-huggingface
- python314Packages.databricks-sdk
- python314Packages.great-tables
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python313Packages.mmengine
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.langchain-chroma
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-fireworks
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- python314Packages.langchain-sail
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.langchain-huggingface
- python314Packages.daft
- python314Packages.nemo-relay
- python314Packages.shiny
- python314Packages.sphinx-llm
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine
- open-webui

---

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/dzqm5310a29bm3pn5nsvz46day21l75m-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2551, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/dzqm5310a29bm3pn5nsvz46day21l75m-python3.13-torch-2.15.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2997, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/5q8gyj7bpf4671gpfdsmrwxbp4bgwl55-python3.14-torch-2.15.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2551, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/5q8gyj7bpf4671gpfdsmrwxbp4bgwl55-python3.14-torch-2.15.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2997, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
