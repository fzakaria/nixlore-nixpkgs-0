From: "brandonchinn178" <brandonchinn178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hooky: 1.0.7 -> 1.0.10
Date: Sun, 29 Nov 2026 16:58:54 +0000
Message-ID: <591097.rc4732306225@nixpkgs.nixlore.dev>
In-Reply-To: <591097.rc4731594390@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev> <591097.rc4731594390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097#discussion_r4732306225
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
> @@ -5,22 +5,22 @@
>  }:
>  
>  let
> -  # Remove when haskellPackages is on GHC 9.12
> +  # TODO: Remove when `haskellPackages` is on GHC 9.12
>    haskellPackages = haskell.packages.ghc912;

Ah thanks! Actually, thinking about this again, I think I should explicitly pin to ghc912, since hooky is normally built with Stack and is pinned to 9.12, so when nixpkgs bumps to 9.14, hooky shouldn't automatically be bumped. Is that the right way to think about it?
