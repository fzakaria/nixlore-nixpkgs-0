From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_17: init at 1.17.1
Date: Wed, 27 Aug 2025 14:11:18 +0000
Message-ID: <437526.rc2304062664@nixpkgs.nixlore.dev>
In-Reply-To: <437526.rc2304022147@nixpkgs.nixlore.dev>
References: <437526@nixpkgs.nixlore.dev> <437526.rc2304022147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437526#discussion_r2304062664
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -328,5 +328,13 @@ rec {
>      doCheck = false;
>    };
>  
> +  crystal_1_17 = generic {
> +    version = "1.17.1";
> +    sha256 = "sha256-+wHhozPhpIsfQy1Lw+V48zvuWCfXzT4IC9KA1AU/DLw=";
> +    binary = binaryCrystal_1_10;
> +    llvmPackages = llvmPackages_18;

Thank you for the input. I chose LLVM 18 because I saw [an upstream commit](https://github.com/crystal-lang/crystal/commit/c2d1a017368bde7cd84db910a69a36cfd7cbfbae#diff-e53dfbfffe62ae3c0b411b3938ccffa9fb6a2ecc565f55785ef8daa756631a6bR22) that seemed to depend on older versions(11 -> 18 -> 11).

However, it would be great if a newer version works too. 👍
