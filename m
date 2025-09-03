From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Wed, 03 Sep 2025 00:20:58 +0000
Message-ID: <437137.r3177604647@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#pullrequestreview-3177604647
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No regressions; looks good. I will run another build of the default bump to make sure there are no critical Darwin regressions left in a few days.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437137`
Commit: `afd965280e1f52dace0327474b6176f23e8c386f`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- tests.cc-wrapper.supported

  :white_check_mark: 54 packages built:

- angle
- bolt_21 (llvmPackages_21.bolt)
- bolt_21.dev (llvmPackages_21.bolt.dev)
- clang_21 (llvmPackages_21.clang, llvmPackages_21.libcxxClang)
- emscripten
- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- flang_21 (llvmPackages_21.flang)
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
- llvmPackages_21.libcxx
- llvmPackages_21.libcxx.dev
- llvmPackages_21.stdenv (llvmPackages_21.libcxxStdenv)
- llvm_21 (llvmPackages_21.llvm)
- llvm_21.dev (llvmPackages_21.llvm.dev)
- llvm_21.lib (llvmPackages_21.llvm.lib)
- llvm_21.python (llvmPackages_21.llvm.python)
- llvmPackages_21.libstdcxxClang
- llvmPackages_21.libunwind
- llvmPackages_21.libunwind.dev
- llvmPackages_21.lldb-manpages
- llvmPackages_21.lldbPlugins.llef
- llvmPackages_21.llvm-manpages
- llvmPackages_21.mlir
- llvmPackages_21.mlir.dev
- llvmPackages_21.openmp
- llvmPackages_21.openmp.dev
- llvmPackages_21.tblgen
- tests.cc-wrapper.llvmTests.llvmPackages_21.clang (tests.cc-wrapper.llvmTests.llvmPackages_21.libcxx)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
