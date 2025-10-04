From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] LLVM 21 updates
Date: Sat, 04 Oct 2025 22:33:09 +0000
Message-ID: <442866.c3368580454@nixpkgs.nixlore.dev>
In-Reply-To: <442866@nixpkgs.nixlore.dev>
References: <442866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442866#issuecomment-3368580454
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442866`
Commit: `b3ea14cafa72dd7d49b1acc59dc2f1094615095e`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- llvmPackages_21.libc (llvmPackages_21.libc-overlay)

  :white_check_mark: 51 packages built:

- bolt_21 (llvmPackages_21.bolt)
- bolt_21.dev (llvmPackages_21.bolt.dev)
- clang_21 (llvmPackages_21.clang, llvmPackages_21.libstdcxxClang)
- lld_21 (llvmPackages_21.lld)
- lld_21.dev (llvmPackages_21.lld.dev)
- lld_21.lib (llvmPackages_21.lld.lib)
- lldb_21 (llvmPackages_21.lldb)
- lldb_21.dev (llvmPackages_21.lldb.dev)
- llvmPackages_21.bintools
- llvmPackages_21.bintools-unwrapped
- llvmPackages_21.bintoolsNoLibc
- llvmPackages_21.clang-manpages
- llvmPackages_21.clang-tools
- llvmPackages_21.libclang (llvmPackages_21.clang-unwrapped)
- llvmPackages_21.libclang.dev (llvmPackages_21.clang-unwrapped.dev)
- llvmPackages_21.libclang.lib (llvmPackages_21.clang-unwrapped.lib)
- llvmPackages_21.libclang.python (llvmPackages_21.clang-unwrapped.python)
- llvmPackages_21.clangNoLibcNoRt (llvmPackages_21.clangNoCompilerRt)
- llvmPackages_21.clangNoCompilerRtWithLibc
- llvmPackages_21.clangNoLibc (llvmPackages_21.clangNoLibcWithBasicRt)
- llvmPackages_21.clangNoLibcxx (llvmPackages_21.clangWithLibcAndBasicRt)
- llvmPackages_21.clangUseLLVM
- llvmPackages_21.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_21.compiler-rt (llvmPackages_21.compiler-rt-libc)
- llvmPackages_21.compiler-rt.dev (llvmPackages_21.compiler-rt-libc.dev)
- llvmPackages_21.compiler-rt-no-libc
- llvmPackages_21.compiler-rt-no-libc.dev
- llvmPackages_21.libc-full
- llvmPackages_21.libc-full.dev
- llvmPackages_21.libcxx
- llvmPackages_21.libcxx.dev
- llvmPackages_21.libcxxClang
- llvmPackages_21.libcxxStdenv
- llvm_21 (llvmPackages_21.llvm)
- llvm_21.dev (llvmPackages_21.llvm.dev)
- llvm_21.lib (llvmPackages_21.llvm.lib)
- llvm_21.python (llvmPackages_21.llvm.python)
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
- tests.cc-wrapper.llvmTests.llvmPackages_21.clang
- tests.cc-wrapper.llvmTests.llvmPackages_21.libcxx
- tests.cc-wrapper.supported

---

Error logs: `aarch64-linux`

llvmPackages_21.libc
<pre>[1206/1802] Building C object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/emutls.c.o
[1207/1802] Building C object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/cpu_model/aarch64.c.o
[1208/1802] Building CXX object libc/test/src/math/performance_testing/CMakeFiles/libc_diff_test_utils.dir/Timer.cpp.o
[1209/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-abi.S.o
[1210/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o
[1211/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o
[1212/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-opt-memset-memchr.S.o
[1213/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o
[1214/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o
[1215/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/aarch64/sme-libc-opt-memcpy-memmove.S.o
[1216/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o
[1217/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o
[1218/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o
[1219/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o
[1220/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o
[1221/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o
[1222/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o
[1223/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o
[1224/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o
ninja: build stopped: subcommand failed.</pre>
