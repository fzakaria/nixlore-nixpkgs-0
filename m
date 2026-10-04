From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: properly use cudaCapabilities
Date: Sun, 04 Oct 2026 21:47:29 +0000
Message-ID: <570297.c5984740432@nixpkgs.nixlore.dev>
In-Reply-To: <570297@nixpkgs.nixlore.dev>
References: <570297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570297#issuecomment-5984740432
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570297 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests --package pkgsCuda.suitesparse --package cudaPackages_13.pkgs.suitesparse`
Commit: `a2d62fe0ec8fee924871c2a82df29767ac42e3c1`

---
### `x86_64-linux`

  ✅ 2 packages built:

- pkgsCuda.suitesparse
- cudaPackages_13.pkgs.suitesparse
