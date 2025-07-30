From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.0-rc1 -> 21.1.0-rc2
Date: Wed, 30 Jul 2025 02:54:29 +0000
Message-ID: <429385.r3069748004@nixpkgs.nixlore.dev>
In-Reply-To: <429385@nixpkgs.nixlore.dev>
References: <429385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429385#pullrequestreview-3069748004
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429385`
Commit: `2a725ee8933aebd0492efb2cda91e3f5b7c41958`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.cc-wrapper.supported

  :white_check_mark: 46 packages built:

- bolt_21 (llvmPackages_21.bolt)
- bolt_21.dev (llvmPackages_21.bolt.dev)
- clang_21 (llvmPackages_21.clang, llvmPackages_21.libcxxClang)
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

The `tests.cc-wrapper.supported` failure is pre‐existing; apparently every GCC except 14 is just broken on `aarch64-darwin` right now.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
