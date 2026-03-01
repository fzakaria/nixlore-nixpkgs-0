From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: 0.78.0 -> 0.94.0
Date: Sun, 01 Mar 2026 19:09:23 +0000
Message-ID: <495409.c3980804339@nixpkgs.nixlore.dev>
In-Reply-To: <495409@nixpkgs.nixlore.dev>
References: <495409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495409#issuecomment-3980804339
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495409`
Commit: `b77ed8ab8080273e8e5ad27a298b40faec909c04`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- dbx
- dbx.dist
- python313Packages.executorch
- python313Packages.executorch.dist

  :white_check_mark: 20 packages built:

- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- dbx
- dbx.dist

  :white_check_mark: 20 packages built:

- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- dbx
- dbx.dist

  :white_check_mark: 20 packages built:

- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- dbx
- dbx.dist

  :white_check_mark: 20 packages built:

- mlflow-server
- mlflow-server.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/../executorch/runtime/core/exec_aten/util/scalar_type_util.h:1128:7: note: in expansion of macro ‘ET_INTERNAL_SWITCH_CASE_REAL_TYPES’
 1128 |       ET_INTERNAL_SWITCH_CASE_REAL_TYPES(CTYPE_ALIAS, __VA_ARGS__))
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/kernels/portable/cpu/op_sub.cpp:57:3: note: in expansion of macro ‘ET_SWITCH_REAL_TYPES’
   57 |   ET_SWITCH_REAL_TYPES(compute_type, ctx, op_name, CTYPE_COMPUTE, [&amp;]() {
      |   ^~~~~~~~~~~~~~~~~~~~
[ 98%] Building CXX object kernels/portable/CMakeFiles/optimized_portable_kernels.dir/cpu/util/select_copy_util.cpp.o
[ 98%] Building CXX object kernels/portable/CMakeFiles/optimized_portable_kernels.dir/cpu/util/slice_util.cpp.o
[ 98%] Building CXX object kernels/portable/CMakeFiles/optimized_portable_kernels.dir/cpu/util/stack_util.cpp.o
[ 98%] Building CXX object kernels/portable/CMakeFiles/optimized_portable_kernels.dir/cpu/util/upsample_util.cpp.o
[ 98%] Linking CXX static library libeigen_blas.a
[ 98%] Built target eigen_blas
[ 98%] Linking CXX static library liboptimized_portable_kernels.a
[ 98%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/csry57ibd85gpfl0w73kgpakyjc4i23p-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
