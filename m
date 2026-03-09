From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kagglesdk: 0.1.15 -> 0.1.16
Date: Mon, 09 Mar 2026 12:25:38 +0000
Message-ID: <495713.c4023392426@nixpkgs.nixlore.dev>
In-Reply-To: <495713@nixpkgs.nixlore.dev>
References: <495713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495713#issuecomment-4023392426
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495713`
Commit: `31935999c69b0c2a2fe8b111b348359d1caa6c6f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist

  :white_check_mark: 14 packages built:

- kaggle (python313Packages.kaggle)
- kaggle.dist (python313Packages.kaggle.dist)
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kagglesdk
- python313Packages.kagglesdk.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kaggle
- python314Packages.kaggle.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kagglesdk
- python314Packages.kagglesdk.dist

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- kaggle (python313Packages.kaggle)
- kaggle.dist (python313Packages.kaggle.dist)
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kagglesdk
- python313Packages.kagglesdk.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kaggle
- python314Packages.kaggle.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kagglesdk
- python314Packages.kagglesdk.dist

---
### `x86_64-darwin`

  :white_check_mark: 14 packages built:

- kaggle (python313Packages.kaggle)
- kaggle.dist (python313Packages.kaggle.dist)
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kagglesdk
- python313Packages.kagglesdk.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kaggle
- python314Packages.kaggle.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kagglesdk
- python314Packages.kagglesdk.dist

---
### `aarch64-darwin`

  :white_check_mark: 14 packages built:

- kaggle (python313Packages.kaggle)
- kaggle.dist (python313Packages.kaggle.dist)
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kagglesdk
- python313Packages.kagglesdk.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kaggle
- python314Packages.kaggle.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kagglesdk
- python314Packages.kagglesdk.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>  957 |   ET_INTERNAL_SWITCH_CASE_INT_TYPES(CTYPE_ALIAS, __VA_ARGS__) \
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/../executorch/runtime/core/exec_aten/util/scalar_type_util.h:1128:7: note: in expansion of macro ‘ET_INTERNAL_SWITCH_CASE_REAL_TYPES’
 1128 |       ET_INTERNAL_SWITCH_CASE_REAL_TYPES(CTYPE_ALIAS, __VA_ARGS__))
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/executorch/kernels/portable/cpu/op_sub.cpp:57:3: note: in expansion of macro ‘ET_SWITCH_REAL_TYPES’
   57 |   ET_SWITCH_REAL_TYPES(compute_type, ctx, op_name, CTYPE_COMPUTE, [&amp;]() {
      |   ^~~~~~~~~~~~~~~~~~~~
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
