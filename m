From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-checkpoint: 4.3.1 -> 4.3.2
Date: Sat, 14 Nov 2026 18:24:01 +0000
Message-ID: <588106.c6882174230@nixpkgs.nixlore.dev>
In-Reply-To: <588106@nixpkgs.nixlore.dev>
References: <588106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588106#issuecomment-6882174230
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588106 --checkout commit`
Commit: `887a080b6d1972a987edf50e9ad4676a1a4d0586`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.daft
- python313Packages.mmcv
- python314Packages.mmcv
- python314Packages.daft

  ✅ 57 packages built:

- langgraph-cli
- python313Packages.databricks-sdk
- python313Packages.langchain
- mlflow-server
- python313Packages.langchain-anthropic
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.langchain-aws
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
- python313Packages.mmengine
- python313Packages.nemo-relay
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- open-webui
- python314Packages.mlflow
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine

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
