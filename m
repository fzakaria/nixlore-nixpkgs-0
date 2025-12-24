From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.7 -> 21.1.8
Date: Wed, 24 Dec 2025 01:17:02 +0000
Message-ID: <463103.c3688337536@nixpkgs.nixlore.dev>
In-Reply-To: <463103@nixpkgs.nixlore.dev>
References: <463103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463103#issuecomment-3688337536
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463103 --package pkgsLLVM.llvmPackages_21 --package llvmPackages_21`
Commit: `e4bf5af26ddce97d6abd6760a328ffa5c6971698`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- pkgsLLVM.llvmPackages_21.libc
- pkgsLLVM.llvmPackages_21.lldb
- pkgsLLVM.llvmPackages_21.lldb-manpages
- pkgsLLVM.llvmPackages_21.lldb.dev (pkgsLLVM.llvmPackages_21.lldb.dev.dev)
- pkgsLLVM.llvmPackages_21.lldbPlugins.llef

  :white_check_mark: 105 packages built:

- llvmPackages_21.bintools
- llvmPackages_21.bintools-unwrapped
- llvmPackages_21.bintoolsNoLibc
- llvmPackages_21.bolt
- llvmPackages_21.bolt.dev (llvmPackages_21.bolt.dev.dev)
- llvmPackages_21.clang
- llvmPackages_21.clang-manpages
- llvmPackages_21.clang-manpages.debug (llvmPackages_21.clang-manpages.debug.debug)
- llvmPackages_21.clang-tools
- llvmPackages_21.clangNoCompilerRtWithLibc
- llvmPackages_21.clangNoLibc
- llvmPackages_21.clangNoLibcNoRt
- llvmPackages_21.clangNoLibcxx
- llvmPackages_21.clangUseLLVM
- llvmPackages_21.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_21.compiler-rt
- llvmPackages_21.compiler-rt-no-libc
- llvmPackages_21.compiler-rt-no-libc.dev (llvmPackages_21.compiler-rt-no-libc.dev.dev)
- llvmPackages_21.compiler-rt.dev (llvmPackages_21.compiler-rt.dev.dev)
- llvmPackages_21.flang
- llvmPackages_21.libc
- llvmPackages_21.libc-full
- llvmPackages_21.libc-full.dev (llvmPackages_21.libc-full.dev.dev)
- llvmPackages_21.libclang
- llvmPackages_21.libclang.debug (llvmPackages_21.libclang.debug.debug, llvmPackages_21.libclang.debug.dev, llvmPackages_21.libclang.debug.lib, llvmPackages_21.libclang.debug.python)
- llvmPackages_21.libclang.dev (llvmPackages_21.libclang.dev.debug, llvmPackages_21.libclang.dev.dev, llvmPackages_21.libclang.dev.lib, llvmPackages_21.libclang.dev.python)
- llvmPackages_21.libclang.lib (llvmPackages_21.libclang.lib.debug, llvmPackages_21.libclang.lib.dev, llvmPackages_21.libclang.lib.lib, llvmPackages_21.libclang.lib.python)
- llvmPackages_21.libclang.python (llvmPackages_21.libclang.python.debug, llvmPackages_21.libclang.python.dev, llvmPackages_21.libclang.python.lib, llvmPackages_21.libclang.python.python)
- llvmPackages_21.libclc
- llvmPackages_21.libclc.dev (llvmPackages_21.libclc.dev.dev)
- llvmPackages_21.libcxx
- llvmPackages_21.libcxx.dev (llvmPackages_21.libcxx.dev.dev)
- llvmPackages_21.libcxxClang
- llvmPackages_21.libcxxStdenv
- llvmPackages_21.libunwind
- llvmPackages_21.libunwind.dev (llvmPackages_21.libunwind.dev.dev)
- llvmPackages_21.lld
- llvmPackages_21.lld.dev (llvmPackages_21.lld.dev.dev, llvmPackages_21.lld.dev.lib)
- llvmPackages_21.lld.lib (llvmPackages_21.lld.lib.dev, llvmPackages_21.lld.lib.lib)
- llvmPackages_21.lldb
- llvmPackages_21.lldb-manpages
- llvmPackages_21.lldb.dev (llvmPackages_21.lldb.dev.dev)
- llvmPackages_21.lldbPlugins.llef
- llvmPackages_21.llvm
- llvmPackages_21.llvm-manpages
- llvmPackages_21.llvm.dev (llvmPackages_21.llvm.dev.dev, llvmPackages_21.llvm.dev.lib, llvmPackages_21.llvm.dev.python)
- llvmPackages_21.llvm.lib (llvmPackages_21.llvm.lib.dev, llvmPackages_21.llvm.lib.lib, llvmPackages_21.llvm.lib.python)
- llvmPackages_21.llvm.python (llvmPackages_21.llvm.python.dev, llvmPackages_21.llvm.python.lib, llvmPackages_21.llvm.python.python)
- llvmPackages_21.mlir
- llvmPackages_21.mlir.dev (llvmPackages_21.mlir.dev.dev)
- llvmPackages_21.openmp
- llvmPackages_21.openmp.dev (llvmPackages_21.openmp.dev.dev)
- llvmPackages_21.stdenv
- llvmPackages_21.systemLibcxxClang
- llvmPackages_21.tblgen
- pkgsLLVM.llvmPackages_21.bintools
- pkgsLLVM.llvmPackages_21.bintools-unwrapped
- pkgsLLVM.llvmPackages_21.bintoolsNoLibc
- pkgsLLVM.llvmPackages_21.bolt
- pkgsLLVM.llvmPackages_21.bolt.dev (pkgsLLVM.llvmPackages_21.bolt.dev.dev)
- pkgsLLVM.llvmPackages_21.clang
- pkgsLLVM.llvmPackages_21.clang-manpages
- pkgsLLVM.llvmPackages_21.clang-manpages.debug (pkgsLLVM.llvmPackages_21.clang-manpages.debug.debug)
- pkgsLLVM.llvmPackages_21.clang-tools
- pkgsLLVM.llvmPackages_21.clangNoCompilerRtWithLibc
- pkgsLLVM.llvmPackages_21.clangNoLibc
- pkgsLLVM.llvmPackages_21.clangNoLibcNoRt
- pkgsLLVM.llvmPackages_21.clangNoLibcxx
- pkgsLLVM.llvmPackages_21.clangWithLibcAndBasicRtAndLibcxx
- pkgsLLVM.llvmPackages_21.compiler-rt
- pkgsLLVM.llvmPackages_21.compiler-rt-no-libc
- pkgsLLVM.llvmPackages_21.compiler-rt-no-libc.dev (pkgsLLVM.llvmPackages_21.compiler-rt-no-libc.dev.dev)
- pkgsLLVM.llvmPackages_21.compiler-rt.dev (pkgsLLVM.llvmPackages_21.compiler-rt.dev.dev)
- pkgsLLVM.llvmPackages_21.flang
- pkgsLLVM.llvmPackages_21.libc-full
- pkgsLLVM.llvmPackages_21.libc-full.dev (pkgsLLVM.llvmPackages_21.libc-full.dev.dev)
- pkgsLLVM.llvmPackages_21.libclang
- pkgsLLVM.llvmPackages_21.libclang.debug (pkgsLLVM.llvmPackages_21.libclang.debug.debug, pkgsLLVM.llvmPackages_21.libclang.debug.dev, pkgsLLVM.llvmPackages_21.libclang.debug.lib, pkgsLLVM.llvmPackages_21.libclang.debug.python)
- pkgsLLVM.llvmPackages_21.libclang.dev (pkgsLLVM.llvmPackages_21.libclang.dev.debug, pkgsLLVM.llvmPackages_21.libclang.dev.dev, pkgsLLVM.llvmPackages_21.libclang.dev.lib, pkgsLLVM.llvmPackages_21.libclang.dev.python)
- pkgsLLVM.llvmPackages_21.libclang.lib (pkgsLLVM.llvmPackages_21.libclang.lib.debug, pkgsLLVM.llvmPackages_21.libclang.lib.dev, pkgsLLVM.llvmPackages_21.libclang.lib.lib, pkgsLLVM.llvmPackages_21.libclang.lib.python)
- pkgsLLVM.llvmPackages_21.libclang.python (pkgsLLVM.llvmPackages_21.libclang.python.debug, pkgsLLVM.llvmPackages_21.libclang.python.dev, pkgsLLVM.llvmPackages_21.libclang.python.lib, pkgsLLVM.llvmPackages_21.libclang.python.python)
- pkgsLLVM.llvmPackages_21.libclc
- pkgsLLVM.llvmPackages_21.libclc.dev (pkgsLLVM.llvmPackages_21.libclc.dev.dev)
- pkgsLLVM.llvmPackages_21.libcxx
- pkgsLLVM.llvmPackages_21.libcxx.dev (pkgsLLVM.llvmPackages_21.libcxx.dev.dev)
- pkgsLLVM.llvmPackages_21.libcxxClang
- pkgsLLVM.llvmPackages_21.libcxxStdenv
- pkgsLLVM.llvmPackages_21.libstdcxxClang
- pkgsLLVM.llvmPackages_21.libunwind
- pkgsLLVM.llvmPackages_21.libunwind.dev (pkgsLLVM.llvmPackages_21.libunwind.dev.dev)
- pkgsLLVM.llvmPackages_21.lld
- pkgsLLVM.llvmPackages_21.lld.dev (pkgsLLVM.llvmPackages_21.lld.dev.dev, pkgsLLVM.llvmPackages_21.lld.dev.lib)
- pkgsLLVM.llvmPackages_21.lld.lib (pkgsLLVM.llvmPackages_21.lld.lib.dev, pkgsLLVM.llvmPackages_21.lld.lib.lib)
- pkgsLLVM.llvmPackages_21.llvm
- pkgsLLVM.llvmPackages_21.llvm-manpages
- pkgsLLVM.llvmPackages_21.llvm.dev (pkgsLLVM.llvmPackages_21.llvm.dev.dev, pkgsLLVM.llvmPackages_21.llvm.dev.lib, pkgsLLVM.llvmPackages_21.llvm.dev.python)
- pkgsLLVM.llvmPackages_21.llvm.lib (pkgsLLVM.llvmPackages_21.llvm.lib.dev, pkgsLLVM.llvmPackages_21.llvm.lib.lib, pkgsLLVM.llvmPackages_21.llvm.lib.python)
- pkgsLLVM.llvmPackages_21.llvm.python (pkgsLLVM.llvmPackages_21.llvm.python.dev, pkgsLLVM.llvmPackages_21.llvm.python.lib, pkgsLLVM.llvmPackages_21.llvm.python.python)
- pkgsLLVM.llvmPackages_21.mlir
- pkgsLLVM.llvmPackages_21.mlir.dev (pkgsLLVM.llvmPackages_21.mlir.dev.dev)
- pkgsLLVM.llvmPackages_21.openmp
- pkgsLLVM.llvmPackages_21.openmp.dev (pkgsLLVM.llvmPackages_21.openmp.dev.dev)
- pkgsLLVM.llvmPackages_21.stdenv
- pkgsLLVM.llvmPackages_21.systemLibcxxClang
- pkgsLLVM.llvmPackages_21.tblgen

---

Error logs: `x86_64-linux`

pkgsLLVM.llvmPackages_21.libc
<pre>x86_64-unknown-linux-gnu-ld: error: undefined symbol: typeinfo for __cxxabiv1::__vmi_class_type_info
&gt;&gt;&gt; referenced by ubsan_type_hash_itanium.cpp:141 (/build/libc-src-21.1.8/compiler-rt/lib/ubsan/ubsan_type_hash_itanium.cpp:141)
&gt;&gt;&gt;               compiler-rt/lib/ubsan/CMakeFiles/RTUbsan_cxx.x86_64.dir/ubsan_type_hash_itanium.cpp.o:(isDerivedFromAtOffset(__cxxabiv1::__class_type_info const*, __cxxabiv1::__class_type_info const*, long))
&gt;&gt;&gt; referenced by ubsan_type_hash_itanium.cpp:178 (/build/libc-src-21.1.8/compiler-rt/lib/ubsan/ubsan_type_hash_itanium.cpp:178)
&gt;&gt;&gt;               compiler-rt/lib/ubsan/CMakeFiles/RTUbsan_cxx.x86_64.dir/ubsan_type_hash_itanium.cpp.o:(findBaseAtOffset(__cxxabiv1::__class_type_info const*, long))
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[1760/1823] Generating exported symbols for clang_rt.tsan_cxx-x86_64
[1761/1823] Linking CXX shared library compiler-rt/lib/linux/libclang_rt.dyndd-x86_64.so
[1762/1823] Generating exported symbols for clang_rt.tsan-x86_64
[1763/1823] Building CXX object compiler-rt/lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerTracePC.cpp.o
[1764/1823] Building CXX object compiler-rt/lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerDataFlowTrace.cpp.o
[1765/1823] Building CXX object compiler-rt/lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerFork.cpp.o
[1766/1823] Building CXX object compiler-rt/lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerDriver.cpp.o
[1767/1823] Building CXX object compiler-rt/lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerLoop.cpp.o
[1768/1823] Building CXX object compiler-rt/lib/fuzzer/CMakeFiles/RTfuzzer.x86_64.dir/FuzzerMerge.cpp.o
[1769/1823] Building CXX object compiler-rt/lib/memprof/CMakeFiles/RTMemprof_dynamic.x86_64.dir/memprof_interceptors.cpp.o
[1770/1823] Building CXX object compiler-rt/lib/orc/CMakeFiles/RTOrc.x86_64.dir/elfnix_platform.cpp.o
[1771/1823] Building CXX object compiler-rt/lib/tsan/rtl/CMakeFiles/clang_rt.tsan-dynamic-x86_64.dir/tsan_interceptors_posix.cpp.o
[1772/1823] Building CXX object compiler-rt/lib/asan/CMakeFiles/RTAsan_dynamic.x86_64.dir/asan_interceptors.cpp.o
ninja: build stopped: subcommand failed.</pre>

pkgsLLVM.llvmPackages_21.lldb
<pre>-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qpwyxhr949jjw4pfx6vr9vny69iajzgw-x86_64-unknown-linux-gnu-clang-wrapper-21.1.8/bin/x86_64-unknown-linux-gnu-clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
-- Found ZLIB: /nix/store/f1r6kzcd5nzvmn5sfy4y83hwscpbbqpv-zlib-x86_64-unknown-linux-gnu-1.3.1/lib/libz.so (found version &quot;1.3.1&quot;)
-- Found LibXml2: /nix/store/jfay4d8k7rg5y0yvrv8qils9nvig9lg7-libxml2-x86_64-unknown-linux-gnu-2.15.1/lib/libxml2.so (found version &quot;2.15.1&quot;)
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
CMake Error at cmake/modules/LLDBStandalone.cmake:49 (message):
  Attempting to cross-compile LLDB standalone but no native LLVM build

          found. Please cross-compile LLVM as well.
Call Stack (most recent call first):
  CMakeLists.txt:35 (include)

-- Configuring incomplete, errors occurred!</pre>
