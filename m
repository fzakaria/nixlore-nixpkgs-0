From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{22,23,git}.compiler-rt: fix no-libc build on aarch64-linux
Date: Sun, 04 Oct 2026 14:58:01 +0000
Message-ID: <566346.r5406766417@nixpkgs.nixlore.dev>
In-Reply-To: <566346@nixpkgs.nixlore.dev>
References: <566346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566346#pullrequestreview-5406766417
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems reasonable. though it would indeed be nicer to have this fixed upstream, this seems like a straightforward enough patch. built `llvmPackages_22.compiler-rt-no-libc` and `llvmPackages_23.compiler-rt-no-libc` on aarch64-linux to test this, with no issues.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566346`
Commit: `8c59070cfe9e4b4c6c96747d376fd286b4e6751a`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- tests.cc-wrapper.supported

  ✅ 21 packages built:

- llvmPackages_22.clangNoLibc (llvmPackages_22.clangNoLibcWithBasicRt)
- llvmPackages_22.clangNoLibcxx (llvmPackages_22.clangWithLibcAndBasicRt)
- llvmPackages_22.compiler-rt-no-libc
- llvmPackages_22.libcxx
- llvmPackages_22.libcxxClang
- llvmPackages_22.clangUseLLVM
- llvmPackages_22.libunwind
- llvmPackages_22.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_22.libcxxStdenv
- llvmPackages_23.clangNoLibcxx (llvmPackages_23.clangWithLibcAndBasicRt)
- llvmPackages_23.clangNoLibc (llvmPackages_23.clangNoLibcWithBasicRt)
- llvmPackages_23.compiler-rt-no-libc
- llvmPackages_23.libcxx
- llvmPackages_23.libcxxClang
- llvmPackages_23.clangUseLLVM
- llvmPackages_23.libunwind
- llvmPackages_23.libcxxStdenv
- llvmPackages_23.clangWithLibcAndBasicRtAndLibcxx
- rocmPackages.llvm.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_22.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_23.libcxx

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
