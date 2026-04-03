From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-tokenizers: 1.1.0 -> 1.2.0
Date: Fri, 03 Apr 2026 08:04:23 +0000
Message-ID: <506225.c4182427103@nixpkgs.nixlore.dev>
In-Reply-To: <506225@nixpkgs.nixlore.dev>
References: <506225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506225#issuecomment-4182427103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506225`
Commit: `71004e28ce915ef84e830e0cd760b54c9a916492`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist

  :white_check_mark: 4 packages built:

- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist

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
make[3]: *** [CMakeFiles/util.dir/build.make:79: CMakeFiles/util.dir/extension/aten_util/aten_bridge.cpp.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:1074: CMakeFiles/util.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
[ 98%] Linking CXX static library libeigen_blas.a
[ 98%] Built target eigen_blas
[ 98%] Linking CXX static library liboptimized_portable_kernels.a
[ 98%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/icvzm2c26fawcwhqi1krpk2vcknkjm16-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
