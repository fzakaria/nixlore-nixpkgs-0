From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Mon, 24 Aug 2026 22:45:41 +0000
Message-ID: <553112.c5402521214@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5402521214
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a bit better. What is concerning though, is that `dust` failed to build because `rustc` failed to build. I'm attaching the build log and probably won't have the time to debug further, but I remain available to rerun the builds etc.
[rustc.txt](https://github.com/user-attachments/files/31396232/rustc.txt)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553112 --package llvmPackages.llvm --package llvmPackages.bintools-unwrapped --package llvmPackages.clangNoLibc --package llvmPackages.libllvm --package llvmPackages.clang --package llvmPackages.libcxxClang --package llvmPackages.tblgen --package llvmPackages.lldb --package llvmPackages.flang-rt --package llvmPackages.flang-unwrapped --package llvmPackages.mlir --package llvmPackages.clang-unwrapped --package llvmPackages.systemLibcxxClang --package llvmPackages.bintools --package llvmPackages.clangNoCompilerRtWithLibc --package llvmPackages.clangWithLibcAndBasicRt --package llvmPackages.clang-tools --package llvmPackages.clangNoLibcNoRt --package llvmPackages.lldbPlugins.llef --package llvmPackages.compiler-rt-libc --package llvmPackages.libclang --package llvmPackages.lld --package llvmPackages.flang --package llvmPackages.libunwind --package llvmPackages.bolt --package llvmPackages.bintoolsNoLibc --package llvmPackages.libstdcxxClang --package llvmPackages.clangWithLibcAndBasicRtAndLibcxx --package llvmPackages.clangNoCompilerRt --package llvmPackages.libc --package llvmPackages.libcxx --package dust --package llvmPackages.clangNoLibcxx --package llvmPackages.compiler-rt --package llvmPackages.compiler-rt-no-libc --package llvmPackages.openmp --package llvmPackages.libcxxStdenv --package llvmPackages.clangNoLibcWithBasicRt --package llvmPackages.libc-full`
Commit: `bbd1098378d335ad2e8976a93a793ce7e57faafe`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- dust

  :white_check_mark: 29 packages built:

- llvmPackages.bintools
- llvmPackages.bintools-unwrapped
- llvmPackages.bintoolsNoLibc
- llvmPackages.bolt
- llvmPackages.clang
- llvmPackages.clang-tools
- llvmPackages.clangNoCompilerRtWithLibc
- llvmPackages.clangNoLibc
- llvmPackages.clangNoLibcNoRt
- llvmPackages.clangNoLibcxx
- llvmPackages.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages.compiler-rt
- llvmPackages.compiler-rt-no-libc
- llvmPackages.flang
- llvmPackages.flang-rt
- llvmPackages.flang-unwrapped
- llvmPackages.libclang
- llvmPackages.libcxx
- llvmPackages.libcxxClang
- llvmPackages.libcxxStdenv
- llvmPackages.libstdcxxClang
- llvmPackages.libunwind
- llvmPackages.lld
- llvmPackages.lldb
- llvmPackages.lldbPlugins.llef
- llvmPackages.llvm
- llvmPackages.mlir
- llvmPackages.openmp
- llvmPackages.tblgen
