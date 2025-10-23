From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] art-standalone: add vixl for arm platform support
Date: Thu, 23 Oct 2025 08:30:50 +0000
Message-ID: <453809.c3435734208@nixpkgs.nixlore.dev>
In-Reply-To: <453809@nixpkgs.nixlore.dev>
References: <453809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453809#issuecomment-3435734208
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i tried to cross-compile with pkgsCross.aarch64-multiplatform.android-translation-layer but i get:

<del>
 maybe caching or smth? because on my x86_64 machine that has never built these packages i have no issues or cross compiling

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453809 --additional-package pkgsCross.aarch64-multiplatform.android-translation-layer --additional-package pkgsCross.aarch64-multiplatform.art-standalone`
Commit: `1abc1864c72ddbe7889dfa03e1cdd311c3b4691f`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- android-translation-layer (pkgsCross.aarch64-multiplatform.android-translation-layer)
- art-standalone (pkgsCross.aarch64-multiplatform.art-standalone)
- nixpkgs-manual

</del>

**EDIT**: i've built it on my aarch64 instead of my x86_64.
I had 2 nixpkgs_review running, one on and the one arm64 ad one sshed on x86_64 which actually crashed the kernel because out of ram + swap because during eval memory usage only for nix-env spiked to 18GiB).
i've used another x86_64 machine and got the same issue while cross-compiling
