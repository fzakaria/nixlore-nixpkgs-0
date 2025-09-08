From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 22.0.0-unstable-2025-08-31 -> 22.0.0-unstable-2025-09-07
Date: Mon, 08 Sep 2025 03:35:05 +0000
Message-ID: <441048.rc2329059503@nixpkgs.nixlore.dev>
In-Reply-To: <441048.patch.e7a609e865e1@nixpkgs.nixlore.dev>
References: <441048@nixpkgs.nixlore.dev> <441048.patch.e7a609e865e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441048#discussion_r2329059503
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -33,9 +33,9 @@ let
> [...]
>      "21.1.0".officialRelease.sha256 = "sha256-4DLEZuhREHMl2t0f1iqvXSRSE5VBMVxd94Tj4m8Yf9s=";
>      "22.0.0-git".gitRelease = {
> -      rev = "0b42e117c829c6e127ef4b1bd82807ba01853128";
> -      rev-version = "22.0.0-unstable-2025-08-31";
> -      sha256 = "sha256-rClCPbTYqw0ZO9dJqJn3bqtuu9yxwcEfJs3vAW2xjAc=";
> +      rev = "6fc32e93066c59a39b3c8c9be4e4f416653a917e";
> +      rev-version = "22.0.0-unstable-2025-09-07";
> +      sha256 = "sha256-CRveujx+4IwaNwopUInRbxdwnQb0bD60fzTfXpNZ3aE=";

nit: Not enough of vowels in this hash. Can we recompute with a salt to get something more pronounceable?
