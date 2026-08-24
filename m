From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Mon, 24 Aug 2026 17:52:53 +0000
Message-ID: <553112.c5399188996@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5399188996
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I run Lix with auto-allocate-uids, so some of those failures may be due to that feature. I'll re-run nixpkgs review on a clean macOS to contrast, so don't treat this comment as a blocker

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553112 --package llvmPackages.openmp --package llvmPackages.clang-unwrapped --package llvmPackages.lld --package llvmPackages.tblgen --package llvmPackages.llvm --package llvmPackages.libunwind --package llvmPackages.clangNoCompilerRtWithLibc --package llvmPackages.clangNoCompilerRt --package llvmPackages.systemLibcxxClang --package llvmPackages.compiler-rt-no-libc --package llvmPackages.bintools --package llvmPackages.mlir --package llvmPackages.compiler-rt-libc --package llvmPackages.flang --package llvmPackages.bintoolsNoLibc --package llvmPackages.libcxxStdenv --package llvmPackages.libcxx --package llvmPackages.lldb --package llvmPackages.libllvm --package llvmPackages.clangNoLibcxx --package llvmPackages.libc --package llvmPackages.clang --package llvmPackages.flang-rt --package llvmPackages.libcxxClang --package llvmPackages.libstdcxxClang --package llvmPackages.bintools-unwrapped --package llvmPackages.clangNoLibcWithBasicRt --package llvmPackages.clangWithLibcAndBasicRtAndLibcxx --package llvmPackages.clangNoLibc --package llvmPackages.compiler-rt --package llvmPackages.clangWithLibcAndBasicRt --package llvmPackages.clangNoLibcNoRt --package dust --package llvmPackages.flang-unwrapped --package llvmPackages.libc-full --package llvmPackages.lldbPlugins.llef --package llvmPackages.libclang --package llvmPackages.bolt --package llvmPackages.clang-tools`
Commit: `bbd1098378d335ad2e8976a93a793ce7e57faafe`

---
### `aarch64-darwin`

  :x: 30 packages failed to build:

- dust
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
