From: "arconyx" <arconyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: add clang for build machine to fix cross builds
Date: Mon, 07 Dec 2026 09:51:57 +0000
Message-ID: <598687.c7478233005@nixpkgs.nixlore.dev>
In-Reply-To: <598687@nixpkgs.nixlore.dev>
References: <598687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598687#issuecomment-7478233005
X-GitHub-Login: arconyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --pkgs=pkgsCross.aarch64-multiplatform`
Commit: `105edc46e6f0787c3215dc6d6d09c26ff2aa5b6d`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pkgsCross.aarch64-multiplatform.haskellPackages.nix-cache-server

  ❌ 21 packages failed to build:

- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nil
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-init
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-update
- pkgsCross.aarch64-multiplatform.haskellPackages.nix-serve-ng
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-serve-ng
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nurl
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nil (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nil, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nil)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-init (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-init, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-init)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-serve-ng (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-serve-ng, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-serve-ng)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-update (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-update, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-update)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nurl (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nurl, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nurl)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nixpkgs-reviewFull (pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nixpkgs-reviewFull, pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nixpkgs-reviewFull
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nil
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-init
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-update
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nixpkgs-reviewFull
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nurl
- pkgsCross.aarch64-multiplatform.nix-serve-ng
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-serve-ng
- pkgsCross.aarch64-multiplatform.lixStatic

  ✅ 27 packages built:

- pkgsCross.aarch64-multiplatform.lixPackageSets.git.colmena
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.lix
- pkgsCross.aarch64-multiplatform.lix (pkgsCross.aarch64-multiplatform.lixPackageSets.latest.lix, pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.lix, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.lix)
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-du
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-eval-jobs
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-direnv
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-fast-build
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nixos-anywhere
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nixpkgs-review
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.colmena (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.colmena, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.colmena)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-direnv (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-direnv, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-direnv)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-du (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-du, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-du)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-eval-jobs (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-eval-jobs, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-eval-jobs)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nix-fast-build (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nix-fast-build, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nix-fast-build)
- pkgsCross.aarch64-multiplatform.lixPackageSets.git.nixos-rebuild-ng
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nixos-anywhere (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nixos-anywhere, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nixos-anywhere)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nixos-rebuild-ng (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nixos-rebuild-ng, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nixos-rebuild-ng)
- pkgsCross.aarch64-multiplatform.lixPackageSets.latest.nixpkgs-review (pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_95.nixpkgs-review, pkgsCross.aarch64-multiplatform.lixPackageSets.stable.nixpkgs-review)
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.colmena
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.lix
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-direnv
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-eval-jobs
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-fast-build
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nix-du
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nixos-anywhere
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nixos-rebuild-ng
- pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.nixpkgs-review
