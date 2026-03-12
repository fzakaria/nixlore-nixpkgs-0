From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: 22.1.0-rc3 -> 22.1.2
Date: Thu, 12 Mar 2026 16:47:32 +0000
Message-ID: <493742.c4048299380@nixpkgs.nixlore.dev>
In-Reply-To: <493742@nixpkgs.nixlore.dev>
References: <493742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493742#issuecomment-4048299380
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493742`
Commit: `2a750243a97536121069de432f15ea965bdd81b1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- llvmPackages_22.libc (llvmPackages_22.libc-overlay)

  :white_check_mark: 78 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- bolt_22 (llvmPackages_22.bolt)
- bolt_22.dev (llvmPackages_22.bolt.dev)
- clang_22 (llvmPackages_22.clang, llvmPackages_22.libstdcxxClang)
- collision
- coverage-reporter
- crystal (crystal_1_19)
- crystal.bin (crystal_1_19.bin)
- crystal.lib (crystal_1_19.lib)
- crystal2nix
- crystalline
- flang_22 (llvmPackages_22.flang)
- gi-crystal
- icr
- invidious
- kakoune-cr
- lld_22 (llvmPackages_22.lld)
- lld_22.dev (llvmPackages_22.lld.dev)
- lld_22.lib (llvmPackages_22.lld.lib)
- lldb_22 (llvmPackages_22.lldb)
- lldb_22.dev (llvmPackages_22.lldb.dev)
- llvmPackages_22.bintools
- llvmPackages_22.bintools-unwrapped
- llvmPackages_22.bintoolsNoLibc
- llvmPackages_22.clang-manpages
- llvmPackages_22.clang-manpages.debug
- llvmPackages_22.clang-tools
- llvmPackages_22.libclang (llvmPackages_22.clang-unwrapped)
- llvmPackages_22.libclang.debug (llvmPackages_22.clang-unwrapped.debug)
- llvmPackages_22.libclang.dev (llvmPackages_22.clang-unwrapped.dev)
- llvmPackages_22.libclang.lib (llvmPackages_22.clang-unwrapped.lib)
- llvmPackages_22.libclang.python (llvmPackages_22.clang-unwrapped.python)
- llvmPackages_22.clangNoLibcNoRt (llvmPackages_22.clangNoCompilerRt)
- llvmPackages_22.clangNoCompilerRtWithLibc
- llvmPackages_22.clangNoLibc (llvmPackages_22.clangNoLibcWithBasicRt)
- llvmPackages_22.clangNoLibcxx (llvmPackages_22.clangWithLibcAndBasicRt)
- llvmPackages_22.clangUseLLVM
- llvmPackages_22.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_22.compiler-rt (llvmPackages_22.compiler-rt-libc)
- llvmPackages_22.compiler-rt.dev (llvmPackages_22.compiler-rt-libc.dev)
- llvmPackages_22.compiler-rt-no-libc
- llvmPackages_22.compiler-rt-no-libc.dev
- llvmPackages_22.libc-full
- llvmPackages_22.libc-full.dev
- llvmPackages_22.libcxx
- llvmPackages_22.libcxx.dev
- llvmPackages_22.libcxxClang
- llvmPackages_22.libcxxStdenv
- llvm_22 (llvmPackages_22.llvm)
- llvm_22.dev (llvmPackages_22.llvm.dev)
- llvm_22.lib (llvmPackages_22.llvm.lib)
- llvm_22.python (llvmPackages_22.llvm.python)
- llvmPackages_22.libunwind
- llvmPackages_22.libunwind.dev
- llvmPackages_22.lldb-manpages
- llvmPackages_22.lldbPlugins.llef
- llvmPackages_22.llvm-manpages
- llvmPackages_22.mlir
- llvmPackages_22.mlir.dev
- llvmPackages_22.openmp
- llvmPackages_22.openmp.dev
- llvmPackages_22.stdenv
- llvmPackages_22.systemLibcxxClang
- llvmPackages_22.tblgen
- lucky-cli
- mint
- oq
- rtfm
- shards
- tests.cc-wrapper.llvmTests.llvmPackages_22.clang
- tests.cc-wrapper.llvmTests.llvmPackages_22.libcxx
- tests.cc-wrapper.supported
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

llvmPackages_22.libc
<pre>[203/1923] Building CXX object compiler-rt/lib/asan/CMakeFiles/RTAsan.x86_64.dir/asan_globals.cpp.o
[204/1923] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof.x86_64.dir/memprof_rtl.cpp.o
[205/1923] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof_cxx.x86_64.dir/memprof_new_delete.cpp.o
[206/1923] Building CXX object compiler-rt/lib/nsan/CMakeFiles/RTNsan.x86_64.dir/nsan_stats.cpp.o
[207/1923] Building CXX object compiler-rt/lib/nsan/CMakeFiles/RTNsan.x86_64.dir/nsan_allocator.cpp.o
[208/1923] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof.x86_64.dir/memprof_thread.cpp.o
[209/1923] Building CXX object compiler-rt/lib/hwasan/CMakeFiles/RTHwasan.x86_64.dir/hwasan_report.cpp.o
[210/1923] Building CXX object compiler-rt/lib/dfsan/CMakeFiles/clang_rt.dfsan-x86_64.dir/dfsan.cpp.o
[211/1923] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof.x86_64.dir/memprof_rawprofile.cpp.o
[212/1923] Building CXX object compiler-rt/lib/dfsan/CMakeFiles/clang_rt.dfsan-x86_64.dir/dfsan_interceptors.cpp.o
[213/1923] Building CXX object compiler-rt/lib/hwasan/CMakeFiles/RTHwasan.x86_64.dir/hwasan_interceptors.cpp.o
[214/1923] Building CXX object compiler-rt/lib/lsan/CMakeFiles/RTLSanCommon.x86_64.dir/lsan_common.cpp.o
[215/1923] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof.x86_64.dir/memprof_allocator.cpp.o
[216/1923] Building CXX object compiler-rt/lib/hwasan/CMakeFiles/RTHwasanAliases.x86_64.dir/hwasan_allocator.cpp.o
[217/1923] Building CXX object compiler-rt/lib/dfsan/CMakeFiles/clang_rt.dfsan-x86_64.dir/dfsan_custom.cpp.o
[218/1923] Building CXX object compiler-rt/lib/dfsan/CMakeFiles/clang_rt.dfsan-x86_64.dir/dfsan_allocator.cpp.o
[219/1923] Building CXX object compiler-rt/lib/hwasan/CMakeFiles/RTHwasanAliases.x86_64.dir/hwasan_interceptors.cpp.o
[220/1923] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof.x86_64.dir/memprof_interceptors.cpp.o
[221/1923] Building CXX object compiler-rt/lib/asan/CMakeFiles/RTAsan.x86_64.dir/asan_interceptors.cpp.o
ninja: build stopped: subcommand failed.</pre>
