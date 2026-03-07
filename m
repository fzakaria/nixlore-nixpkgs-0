From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.packages.ghc914.haskell-debugger: fix compilation
Date: Sat, 07 Mar 2026 14:54:36 +0000
Message-ID: <496489.rc2899849433@nixpkgs.nixlore.dev>
In-Reply-To: <496489.rc2899543816@nixpkgs.nixlore.dev>
References: <496489@nixpkgs.nixlore.dev> <496489.rc2899543816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496489#discussion_r2899849433
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1966,6 +1966,9 @@ builtins.intersectAttrs super {
>      broken = false;
>    }) super.cabal-install;
>  
> +  # lots of errors

Still looking into it (see https://github.com/NixOS/nixpkgs/pull/496626/)
