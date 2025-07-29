From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.0-rc1 -> 21.1.0-rc2
Date: Tue, 29 Jul 2025 16:25:03 +0000
Message-ID: <429385.c3133230878@nixpkgs.nixlore.dev>
In-Reply-To: <429385@nixpkgs.nixlore.dev>
References: <429385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429385#issuecomment-3133230878
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429385`
Commit: `2a725ee8933aebd0492efb2cda91e3f5b7c41958`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- llvmPackages_21.libc

  :white_check_mark: 50 packages built:

- bolt_21
- bolt_21.dev
- clang_21
- lld_21
- lld_21.dev
- lld_21.lib
- lldb_21
- lldb_21.dev
- llvmPackages_21.bintools
- llvmPackages_21.bintools-unwrapped
- llvmPackages_21.bintoolsNoLibc
- llvmPackages_21.clang-manpages
- llvmPackages_21.clang-manpages.debug
- llvmPackages_21.clang-tools
- llvmPackages_21.clang-unwrapped
- llvmPackages_21.clang-unwrapped.debug
- llvmPackages_21.clang-unwrapped.dev
- llvmPackages_21.clang-unwrapped.lib
- llvmPackages_21.clang-unwrapped.python
- llvmPackages_21.clangNoCompilerRt
- llvmPackages_21.clangNoCompilerRtWithLibc
- llvmPackages_21.clangNoLibc
- llvmPackages_21.clangNoLibcxx
- llvmPackages_21.clangUseLLVM
- llvmPackages_21.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_21.compiler-rt
- llvmPackages_21.compiler-rt-no-libc
- llvmPackages_21.compiler-rt-no-libc.dev
- llvmPackages_21.compiler-rt.dev
- llvmPackages_21.libc-full
- llvmPackages_21.libc-full.dev
- llvmPackages_21.libcxx
- llvmPackages_21.libcxx.dev
- llvmPackages_21.libcxxClang
- llvmPackages_21.libcxxStdenv
- llvmPackages_21.libllvm
- llvmPackages_21.libllvm.dev
- llvmPackages_21.libllvm.lib
- llvmPackages_21.libllvm.python
- llvmPackages_21.libunwind
- llvmPackages_21.libunwind.dev
- llvmPackages_21.lldb-manpages
- llvmPackages_21.lldbPlugins.llef
- llvmPackages_21.llvm-manpages
- llvmPackages_21.mlir
- llvmPackages_21.mlir.dev
- llvmPackages_21.openmp
- llvmPackages_21.openmp.dev
- llvmPackages_21.stdenv
- llvmPackages_21.tblgen

---

Error logs: `aarch64-linux`

llvmPackages_21.libc
<pre>[1204/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o
[1205/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o
[1206/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o
[1207/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o
[1208/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o
[1209/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o
[1210/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o
[1211/1802] Building CXX object libc/test/src/math/performance_testing/CMakeFiles/libc_diff_test_utils.dir/Timer.cpp.o
[1212/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.vsprintf.dir/vsprintf.cpp.o
[1213/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.sprintf.dir/sprintf.cpp.o
[1214/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.vsnprintf.dir/vsnprintf.cpp.o
[1215/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.vfprintf.dir/vfprintf.cpp.o
[1216/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.vasprintf.dir/vasprintf.cpp.o
[1217/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.fprintf.dir/fprintf.cpp.o
[1218/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.snprintf.dir/snprintf.cpp.o
[1219/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.printf.dir/printf.cpp.o
[1220/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.vprintf.dir/vprintf.cpp.o
[1221/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.asprintf.dir/asprintf.cpp.o
[1222/1802] Building CXX object compiler-rt/lib/asan/CMakeFiles/RTAsan.aarch64.dir/asan_interceptors.cpp.o
ninja: build stopped: subcommand failed.</pre>
