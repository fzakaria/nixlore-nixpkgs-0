From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 20:13:42 +0000
Message-ID: <434139.c3193884767@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#issuecomment-3193884767
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434139`
Commit: `9aa7d8f3928c478b891faa597c2923dba823eaa6`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chow-tape-model

  :x: 8 packages failed to build:

- driversi686Linux.amdvlk
- falcon
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- obliv-c

  :white_check_mark: 95 packages built:

- anytype
- anytype-heart
- bant
- bazel (bazel_6)
- bfc
- clang_13 (llvmPackages_13.clang, llvmPackages_13.libstdcxxClang)
- cling
- cone
- dale
- dmd
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- klee
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- lld_13 (llvmPackages_13.lld)
- lld_13.dev (llvmPackages_13.lld.dev)
- lld_13.lib (llvmPackages_13.lld.lib)
- llvmPackages_13.bintools
- llvmPackages_13.bintools-unwrapped
- llvmPackages_13.bintoolsNoLibc
- llvmPackages_13.clang-manpages
- llvmPackages_13.clang-manpages.debug
- llvmPackages_13.clang-tools
- llvmPackages_13.libclang (llvmPackages_13.clang-unwrapped)
- llvmPackages_13.libclang.debug (llvmPackages_13.clang-unwrapped.debug)
- llvmPackages_13.libclang.dev (llvmPackages_13.clang-unwrapped.dev)
- llvmPackages_13.libclang.lib (llvmPackages_13.clang-unwrapped.lib)
- llvmPackages_13.libclang.python (llvmPackages_13.clang-unwrapped.python)
- llvmPackages_13.clangNoLibcNoRt (llvmPackages_13.clangNoCompilerRt)
- llvmPackages_13.clangNoCompilerRtWithLibc
- llvmPackages_13.clangNoLibc (llvmPackages_13.clangNoLibcWithBasicRt)
- llvmPackages_13.clangNoLibcxx (llvmPackages_13.clangWithLibcAndBasicRt)
- llvmPackages_13.clangUseLLVM
- llvmPackages_13.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_13.compiler-rt (llvmPackages_13.compiler-rt-libc)
- llvmPackages_13.compiler-rt.dev (llvmPackages_13.compiler-rt-libc.dev)
- llvmPackages_13.compiler-rt-no-libc
- llvmPackages_13.compiler-rt-no-libc.dev
- llvmPackages_13.libcxx
- llvmPackages_13.libcxx.dev
- llvmPackages_13.libcxxClang
- llvmPackages_13.libcxxStdenv
- llvm_13 (llvmPackages_13.llvm)
- llvm_13.dev (llvmPackages_13.llvm.dev)
- llvm_13.lib (llvmPackages_13.llvm.lib)
- llvm_13.python (llvmPackages_13.llvm.python)
- llvmPackages_13.libunwind
- llvmPackages_13.libunwind.dev
- llvmPackages_13.llvm-manpages
- llvmPackages_13.openmp
- llvmPackages_13.stdenv
- llvmPackages_13.tblgen
- oclgrind
- perf_data_converter
- pomerium
- protoc-gen-js
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.itk
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.itk
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- tests.cc-wrapper.llvmTests.llvmPackages_13.clang
- tests.cc-wrapper.llvmTests.llvmPackages_13.libcxx
- tests.cc-wrapper.supported
- verible
- veridian
- xeus-cling

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- falcon
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- obliv-c

  :white_check_mark: 90 packages built:

- anytype
- anytype-heart
- bant
- bazel (bazel_6)
- clang_13 (llvmPackages_13.clang, llvmPackages_13.libstdcxxClang)
- cling
- cone
- dale
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- lld_13 (llvmPackages_13.lld)
- lld_13.dev (llvmPackages_13.lld.dev)
- lld_13.lib (llvmPackages_13.lld.lib)
- llvmPackages_13.bintools
- llvmPackages_13.bintools-unwrapped
- llvmPackages_13.bintoolsNoLibc
- llvmPackages_13.clang-manpages
- llvmPackages_13.clang-manpages.debug
- llvmPackages_13.clang-tools
- llvmPackages_13.libclang (llvmPackages_13.clang-unwrapped)
- llvmPackages_13.libclang.debug (llvmPackages_13.clang-unwrapped.debug)
- llvmPackages_13.libclang.dev (llvmPackages_13.clang-unwrapped.dev)
- llvmPackages_13.libclang.lib (llvmPackages_13.clang-unwrapped.lib)
- llvmPackages_13.libclang.python (llvmPackages_13.clang-unwrapped.python)
- llvmPackages_13.clangNoLibcNoRt (llvmPackages_13.clangNoCompilerRt)
- llvmPackages_13.clangNoCompilerRtWithLibc
- llvmPackages_13.clangNoLibc (llvmPackages_13.clangNoLibcWithBasicRt)
- llvmPackages_13.clangNoLibcxx (llvmPackages_13.clangWithLibcAndBasicRt)
- llvmPackages_13.clangUseLLVM
- llvmPackages_13.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_13.compiler-rt (llvmPackages_13.compiler-rt-libc)
- llvmPackages_13.compiler-rt.dev (llvmPackages_13.compiler-rt-libc.dev)
- llvmPackages_13.compiler-rt-no-libc
- llvmPackages_13.compiler-rt-no-libc.dev
- llvmPackages_13.libcxx
- llvmPackages_13.libcxx.dev
- llvmPackages_13.libcxxClang
- llvmPackages_13.libcxxStdenv
- llvm_13 (llvmPackages_13.llvm)
- llvm_13.dev (llvmPackages_13.llvm.dev)
- llvm_13.lib (llvmPackages_13.llvm.lib)
- llvm_13.python (llvmPackages_13.llvm.python)
- llvmPackages_13.libunwind
- llvmPackages_13.libunwind.dev
- llvmPackages_13.llvm-manpages
- llvmPackages_13.openmp
- llvmPackages_13.stdenv
- llvmPackages_13.tblgen
- oclgrind
- perf_data_converter
- pomerium
- protoc-gen-js
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- tests.cc-wrapper.llvmTests.llvmPackages_13.clang
- tests.cc-wrapper.llvmTests.llvmPackages_13.libcxx
- tests.cc-wrapper.supported
- verible
- veridian
- xeus-cling

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- falcon

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- falcon

---

Error logs: `x86_64-linux`

driversi686Linux.amdvlk
<pre>[1698/3013] Building CXX object compiler/llvm/tools/llvm_dialects/CMakeFiles/llvm_dialects.dir/lib/Dialect/Visitor.cpp.o
[1699/3013] Building CXX object compiler/llvm/lib/Passes/CMakeFiles/LLVMPasses.dir/CodeGenPassBuilder.cpp.o
[1700/3013] Building CXX object compiler/llvm/lib/Passes/CMakeFiles/LLVMPasses.dir/PassBuilderBindings.cpp.o
[1701/3013] Building CXX object compiler/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveDebugValues/VarLocBasedImpl.cpp.o
[1702/3013] Building AMDGPUGenCallingConv.inc...
[1703/3013] Building AMDGPUGenMCPseudoLowering.inc...
[1704/3013] Building AMDGPUGenDisassemblerTables.inc...
[1705/3013] Building AMDGPUGenPostLegalizeGICombiner.inc...
[1706/3013] Building CXX object compiler/llvm/lib/Passes/CMakeFiles/LLVMPasses.dir/StandardInstrumentations.cpp.o
[1707/3013] Building AMDGPUGenPreLegalizeGICombiner.inc...
[1708/3013] Building AMDGPUGenMCCodeEmitter.inc...
[1709/3013] Building CXX object compiler/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveDebugValues/InstrRefBasedImpl.cpp.o
[1710/3013] Building AMDGPUGenAsmWriter.inc...
[1711/3013] Building CXX object compiler/llvm/lib/Passes/CMakeFiles/LLVMPasses.dir/PassBuilderPipelines.cpp.o
[1712/3013] Building AMDGPUGenAsmMatcher.inc...
[1713/3013] Building AMDGPUGenGlobalISel.inc...
[1714/3013] Building AMDGPUGenDAGISel.inc...
[1715/3013] Building AMDGPUGenInstrInfo.inc...
[1716/3013] Building CXX object compiler/llvm/lib/Passes/CMakeFiles/LLVMPasses.dir/PassBuilder.cpp.o
ninja: build stopped: subcommand failed.</pre>

falcon
<pre> 2423 |    friend void opcodeHandler_EXEQ( register VMachine *vm );
      |                                                       ^~
/build/source/include/falcon/vm.h: In member function 'Falcon::int32 Falcon::VMachine::getNextNTD32()':
/build/source/include/falcon/vm.h:491:22: warning: ISO C++17 does not allow 'register' storage class specifier [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-register-Wregister8;;]
  491 |       register int32 ret = *reinterpret_cast<int32 *>(
      |                      ^~~
/build/source/include/falcon/vm.h: In member function 'Falcon::int64 Falcon::VMachine::getNextNTD64()':
/build/source/include/falcon/vm.h:500:22: warning: ISO C++17 does not allow 'register' storage class specifier [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-register-Wregister8;;]
  500 |       register int64 ret = loadInt64(
      |                      ^~~
[ 75%] Built target socket_fm
[ 75%] Linking CXX shared module ../../../../lib/falcon/sqlite3_fm.so
[ 75%] Built target sqlite3_fm
[ 75%] Linking CXX shared module ../../../../lib/falcon/dbi_fm.so
[ 75%] Built target dbi_fm
[ 76%] Linking CXX shared module ../../../../lib/falcon/hash_fm.so
[ 76%] Built target hash_fm
[ 77%] Linking CXX shared module ../../../../lib/falcon/bufext_fm.so
[ 77%] Built target bufext_fm
make: *** [Makefile:136: all] Error 2</pre>

libsForQt5.kdev-python
<pre>/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

obliv-c
<pre>gcc -c src/ext/oblivc/commitReveal.c -o _build/commitReveal.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_network_utils.c -o _build/obliv_network_utils.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/bcrandom.c -o _build/bcrandom.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/privacy-free.c -o _build/privacy-free.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/psi.c -o _build/psi.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/nnob.c -o _build/nnob.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/copy.c -o _build/copy.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_add.c -o _build/obliv_float_add.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_sub.c -o _build/obliv_float_sub.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_div.c -o _build/obliv_float_div.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_eq.c -o _build/obliv_float_eq.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_le.c -o _build/obliv_float_le.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_lt.c -o _build/obliv_float_lt.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_mult.c -o _build/obliv_float_mult.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_neg.c -o _build/obliv_float_neg.o -I src/ext/oblivc -g -O2 -O3
bin/oblivcc -c src/ext/oblivc/copy.oc -o _build/copy.oo -I src/ext/oblivc -g -O2 -O3
/nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/stdlib.h:697:12: error: 'reallocarray' undeclared here (not in a function)
  697 |      __attribute_alloc_size__ ((2, 3))
      |            ^~~~~~~~~~~~
make: *** [_build/depends/copy.od:5: _build/copy.oo] Error 1</pre>

---

Error logs: `aarch64-linux`

falcon
<pre>/build/source/include/falcon/vm.h:491:22: warning: ISO C++17 does not allow 'register' storage class specifier [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-register-Wregister8;;]
  491 |       register int32 ret = *reinterpret_cast<int32 *>(
      |                      ^~~
/build/source/include/falcon/vm.h: In member function 'Falcon::int64 Falcon::VMachine::getNextNTD64()':
/build/source/include/falcon/vm.h:500:22: warning: ISO C++17 does not allow 'register' storage class specifier [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-register-Wregister8;;]
  500 |       register int64 ret = loadInt64(
      |                      ^~~
[ 67%] Linking CXX executable ../../bin/faltest
[ 67%] Linking CXX shared module ../../../../lib/falcon/threading_fm.so
[ 67%] Built target faltest
[ 67%] Linking CXX executable ../../bin/falcon
[ 67%] Built target threading_fm
[ 67%] Built target falcon
[ 67%] Linking CXX executable ../../bin/falpack
[ 67%] Built target falpack
[ 68%] Linking CXX shared module ../../../../lib/falcon/hash_fm.so
[ 68%] Built target hash_fm
[ 69%] Linking CXX shared module ../../../../lib/falcon/bufext_fm.so
[ 69%] Built target bufext_fm
make: *** [Makefile:136: all] Error 2</pre>

libsForQt5.kdev-python
<pre>/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

obliv-c
<pre>gcc -c src/ext/oblivc/commitReveal.c -o _build/commitReveal.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_network_utils.c -o _build/obliv_network_utils.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/bcrandom.c -o _build/bcrandom.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/privacy-free.c -o _build/privacy-free.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/psi.c -o _build/psi.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/nnob.c -o _build/nnob.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/copy.c -o _build/copy.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_add.c -o _build/obliv_float_add.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_sub.c -o _build/obliv_float_sub.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_div.c -o _build/obliv_float_div.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_eq.c -o _build/obliv_float_eq.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_le.c -o _build/obliv_float_le.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_lt.c -o _build/obliv_float_lt.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_mult.c -o _build/obliv_float_mult.o -I src/ext/oblivc -g -O2 -O3
gcc -c src/ext/oblivc/obliv_float_neg.c -o _build/obliv_float_neg.o -I src/ext/oblivc -g -O2 -O3
bin/oblivcc -c src/ext/oblivc/copy.oc -o _build/copy.oo -I src/ext/oblivc -g -O2 -O3
/nix/store/4x5kx7pagn110f80plphg3b62b6z4kvd-glibc-2.40-66-dev/include/stdlib.h:697:12: error: 'reallocarray' undeclared here (not in a function)
  697 |      __attribute_alloc_size__ ((2, 3))
      |            ^~~~~~~~~~~~
make: *** [_build/depends/copy.od:5: _build/copy.oo] Error 1</pre>

---

Error logs: `x86_64-darwin`

falcon
<pre>build flags: -j2 SHELL=/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/bash
[  0%] Building CXX object engine/CMakeFiles/falcon_engine.dir/attribmap.cpp.o
[  0%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/bson.c.o
In file included from /tmp/nix-build-falcon-unstable-2018-10-23.drv-0/source/engine/attribmap.cpp:19:
/tmp/nix-build-falcon-unstable-2018-10-23.drv-0/source/include/falcon/string.h:1047:7: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
 1047 |       register int s = length();
      |       ^~~~~~~~
/tmp/nix-build-falcon-unstable-2018-10-23.drv-0/source/include/falcon/string.h:1064:7: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
 1064 |       register int s = length();
      |       ^~~~~~~~
2 errors generated.
make[2]: *** [engine/CMakeFiles/falcon_engine.dir/build.make:79: engine/CMakeFiles/falcon_engine.dir/attribmap.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1214: engine/CMakeFiles/falcon_engine.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  1%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/md5.c.o
[  1%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/mongo.c.o
[  1%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/numbers.c.o
[  1%] Linking C static library ../../../../lib/libmongoc.a
[  1%] Built target mongoc
make: *** [Makefile:136: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

falcon
<pre>build flags: -j2 SHELL=/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/bash
[  0%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/bson.c.o
[  0%] Building CXX object engine/CMakeFiles/falcon_engine.dir/attribmap.cpp.o
In file included from /tmp/nix-build-falcon-unstable-2018-10-23.drv-1/source/engine/attribmap.cpp:19:
/tmp/nix-build-falcon-unstable-2018-10-23.drv-1/source/include/falcon/string.h:1047:7: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
 1047 |       register int s = length();
      |       ^~~~~~~~
/tmp/nix-build-falcon-unstable-2018-10-23.drv-1/source/include/falcon/string.h:1064:7: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
 1064 |       register int s = length();
      |       ^~~~~~~~
2 errors generated.
make[2]: *** [engine/CMakeFiles/falcon_engine.dir/build.make:79: engine/CMakeFiles/falcon_engine.dir/attribmap.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1214: engine/CMakeFiles/falcon_engine.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  1%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/md5.c.o
[  1%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/mongo.c.o
[  1%] Building C object modules/native/mongodb/src/CMakeFiles/mongoc.dir/numbers.c.o
[  1%] Linking C static library ../../../../lib/libmongoc.a
[  1%] Built target mongoc
make: *** [Makefile:136: all] Error 2</pre>
