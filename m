From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 14:22:08 +0000
Message-ID: <567075.c5847015693@nixpkgs.nixlore.dev>
In-Reply-To: <567075@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#issuecomment-5847015693
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package pkgs.rocmPackages.llvm`
Commit: `00433403504180db1ad0a5b2ac6011414b741be1`

---
### `x86_64-linux`

  ✅ 9 packages built:

- pkgs.rocmPackages.llvm.bintools
- pkgs.rocmPackages.llvm.libcxx
- pkgs.rocmPackages.llvm.lld
- pkgs.rocmPackages.llvm.llvm
- pkgs.rocmPackages.llvm.openmp
- pkgs.rocmPackages.llvm.rocmClangStdenv
- pkgs.rocmPackages.llvm.clang-unwrapped
- pkgs.rocmPackages.llvm.compiler-rt
- pkgs.rocmPackages.llvm.clang

A larger review will likely run into https://github.com/NixOS/nixpkgs/issues/560210. This change just gets `llvm` building cleanly on `staging-next`.
