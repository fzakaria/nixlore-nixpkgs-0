From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport release-26.05] llvmPackages_git: 23.0.0-unstable-2026-07-12 -> 24.0.0-unstable-2026-07-26
Date: Mon, 03 Aug 2026 13:19:26 +0000
Message-ID: <548663.rc3704206638@nixpkgs.nixlore.dev>
In-Reply-To: <548663.patch.be280e6d1455@nixpkgs.nixlore.dev>
References: <548663@nixpkgs.nixlore.dev> <548663.patch.be280e6d1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548663#discussion_r3704206638
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -26,11 +26,11 @@ let
> [...]
>      "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
>      "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
> -    "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
> -    "23.0.0-git".gitRelease = {
> -      rev = "7d24dfa5f29e1794e452aadaa27f994f15568763";
> -      rev-version = "23.0.0-unstable-2026-07-12";
> -      sha256 = "sha256-mHiwOqEvqXyG6OoiVLRrhzb2MK7FqjQm9ez329ngbYw=";
> +    "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";

This should not be part of a commit about updating llvmPackages_git.  Looks like some other update that should be backported first?
