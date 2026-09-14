From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23: 23.1.0 -> 23.1.2
Date: Mon, 14 Sep 2026 00:47:30 +0000
Message-ID: <563016.c5657507721@nixpkgs.nixlore.dev>
In-Reply-To: <563016@nixpkgs.nixlore.dev>
References: <563016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563016#issuecomment-5657507721
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563016`
Commit: `06c503aa92c39f2713e00a412f9fc8e7e7ae61eb`

---
### `aarch64-linux`

  :x: 20 packages failed to build:

- llvmPackages_23.clang-manpages
- llvmPackages_23.clangNoLibc (llvmPackages_23.clangNoLibcWithBasicRt)
- llvmPackages_23.clangNoLibcxx (llvmPackages_23.clangWithLibcAndBasicRt)
- llvmPackages_23.clangUseLLVM
- llvmPackages_23.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_23.compiler-rt-no-libc
- llvmPackages_23.flang
- llvmPackages_23.flang-rt
- llvmPackages_23.flang-unwrapped
- llvmPackages_23.libcxx
- llvmPackages_23.libcxxClang
- llvmPackages_23.libcxxStdenv
- llvmPackages_23.libunwind
- llvmPackages_23.lldb
- llvmPackages_23.lldb-manpages
- llvmPackages_23.lldbPlugins.llef
- llvmPackages_23.llvm-manpages
- llvmPackages_23.openmp
- tests.cc-wrapper.llvmTests.llvmPackages_23.libcxx
- tests.cc-wrapper.supported

  :white_check_mark: 19 packages built:

- llvmPackages_23.bintools
- llvmPackages_23.bintools-unwrapped
- llvmPackages_23.bintoolsNoLibc
- llvmPackages_23.bolt
- llvmPackages_23.clang (llvmPackages_23.libstdcxxClang)
- llvmPackages_23.clang-tools
- llvmPackages_23.libclang (llvmPackages_23.clang-unwrapped)
- llvmPackages_23.clangNoLibcNoRt (llvmPackages_23.clangNoCompilerRt)
- llvmPackages_23.clangNoCompilerRtWithLibc
- llvmPackages_23.compiler-rt (llvmPackages_23.compiler-rt-libc)
- llvmPackages_23.libc (llvmPackages_23.libc-overlay)
- llvmPackages_23.libc-full
- llvmPackages_23.llvm (llvmPackages_23.libllvm)
- llvmPackages_23.lld
- llvmPackages_23.mlir
- llvmPackages_23.stdenv
- llvmPackages_23.systemLibcxxClang
- llvmPackages_23.tblgen
- tests.cc-wrapper.llvmTests.llvmPackages_23.clang

---

Error logs: `aarch64-linux`

llvmPackages_23.clang-manpages
<pre>      File &quot;/nix/store/0bxmpxci4rqdx3xyzd1f00im3pd20d5q-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/config.py&quot;, line 611, in eval_config_file
        raise ConfigError(msg % traceback.format_exc()) from exc
    sphinx.errors.ConfigError: There is a programmable error in your configuration file:

    Traceback (most recent call last):
      File &quot;/nix/store/0bxmpxci4rqdx3xyzd1f00im3pd20d5q-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/config.py&quot;, line 596, in eval_config_file
        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/build/clang-src-23.1.1/clang/build/docs/conf.py&quot;, line 18, in &lt;module&gt;
        from llvm_sphinx import *  # see llvm-project/utils/docs/README.md
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    ModuleNotFoundError: No module named &#x27;llvm_sphinx&#x27;

The full traceback has been saved in:
/build/sphinx-err-gq24sq1q.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
ninja: build stopped: subcommand failed.</pre>

llvmPackages_23.compiler-rt-no-libc
<pre>[383/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o
[384/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o
[385/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o
[386/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o
[387/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o
[388/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o
[389/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o
[390/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o
[391/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o
[392/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o
[393/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o
[394/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o
[395/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o
[396/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o
[397/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o
[398/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o
[399/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o
[400/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o
[401/402] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o
ninja: build stopped: subcommand failed.</pre>

llvmPackages_23.lldb
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/i029ny0bkdrbi09jv0hwlwls1fa814af-lldb-src-23.1.1
source root is lldb-src-23.1.1/lldb
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/y5c39x2m2jk01r2i0bx69f71aasmd53j-gnu-install-dirs.patch
patching file bindings/lua/CMakeLists.txt
Hunk #1 succeeded at 61 with fuzz 2 (offset 5 lines).
patching file bindings/python/CMakeLists.txt
Hunk #1 succeeded at 197 (offset 37 lines).
patching file cmake/modules/AddLLDB.cmake
Hunk #1 succeeded at 329 (offset 220 lines).
patching file tools/intel-features/CMakeLists.txt
patching file source/API/CMakeLists.txt
Hunk #1 FAILED at 115.
1 out of 1 hunk FAILED -- saving rejects to file source/API/CMakeLists.txt.rej</pre>

llvmPackages_23.lldb-manpages
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7i7yxscgd7kjrfri1wc37p7sqmi51hw8-lldb-src-23.1.1
source root is lldb-src-23.1.1/lldb
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/y5c39x2m2jk01r2i0bx69f71aasmd53j-gnu-install-dirs.patch
patching file bindings/lua/CMakeLists.txt
Hunk #1 succeeded at 61 with fuzz 2 (offset 5 lines).
patching file bindings/python/CMakeLists.txt
Hunk #1 succeeded at 197 (offset 37 lines).
patching file cmake/modules/AddLLDB.cmake
Hunk #1 succeeded at 329 (offset 220 lines).
patching file tools/intel-features/CMakeLists.txt
patching file source/API/CMakeLists.txt
Hunk #1 FAILED at 115.
1 out of 1 hunk FAILED -- saving rejects to file source/API/CMakeLists.txt.rej</pre>

llvmPackages_23.llvm-manpages
<pre>      File &quot;/nix/store/0bxmpxci4rqdx3xyzd1f00im3pd20d5q-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/config.py&quot;, line 611, in eval_config_file
        raise ConfigError(msg % traceback.format_exc()) from exc
    sphinx.errors.ConfigError: There is a programmable error in your configuration file:

    Traceback (most recent call last):
      File &quot;/nix/store/0bxmpxci4rqdx3xyzd1f00im3pd20d5q-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/config.py&quot;, line 596, in eval_config_file
        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/build/llvm-src-23.1.1/llvm/docs/conf.py&quot;, line 17, in &lt;module&gt;
        from llvm_sphinx import *  # see llvm-project/utils/docs/README.md
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    ModuleNotFoundError: No module named &#x27;llvm_sphinx&#x27;

The full traceback has been saved in:
/build/sphinx-err-q7wla_d4.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
ninja: build stopped: subcommand failed.</pre>

llvmPackages_23.openmp
<pre>-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/z2qkl46kv87zcs2sfwfjgc75nq0hbzhf-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:24 (message):
  The legacy standalone build mode has been removed.  Please change

      cmake &lt;llvm-project&gt;/openmp

  to

      cmake &lt;llvm-project&gt;/runtimes -DLLVM_ENABLE_RUNTIMES=openmp

  For more details on building the LLVM OpenMP libraries, see
  https://openmp.llvm.org/Building.html

-- Configuring incomplete, errors occurred!</pre>
