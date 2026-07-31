From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: 0.121.0 -> 0.122.0
Date: Fri, 31 Jul 2026 23:31:51 +0000
Message-ID: <545649.c5148324462@nixpkgs.nixlore.dev>
In-Reply-To: <545649@nixpkgs.nixlore.dev>
References: <545649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545649#issuecomment-5148324462
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545649`
Commit: `fb8c623817d5d989fe5b5ffdc08d90c9f26d356f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 15 packages built:

- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 15 packages built:

- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

---
### `aarch64-darwin`

  :white_check_mark: 15 packages built:

- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

---

python313Packages.daft
<pre>   Compiling daft-sql v0.7.14 (/build/source/src/daft-sql)
   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 20m 29s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 21 minutes 10 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python314Packages.daft
<pre>   Compiling daft-sql v0.7.14 (/build/source/src/daft-sql)
   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 19m 57s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 20 minutes 37 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

---

python313Packages.daft
<pre>   Compiling pyo3-log v0.13.3
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling tikv-jemallocator v0.6.1
warning: `daft-scan` (lib) generated 1 warning
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 19m 58s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_aarch64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_aarch64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_aarch64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 20 minutes 15 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_aarch64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python314Packages.daft
<pre>   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
warning: `daft-context` (lib) generated 3 warnings
warning: `daft-logical-plan` (lib) generated 1 warning
warning: `daft-scan` (lib) generated 1 warning
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 7m 39s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_aarch64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_aarch64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_aarch64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 7 minutes 54 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_aarch64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>
