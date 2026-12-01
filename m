From: "brandonchinn178" <brandonchinn178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hooky: 1.0.7 -> 1.0.10
Date: Tue, 01 Dec 2026 18:07:12 +0000
Message-ID: <591097.rc4758666731@nixpkgs.nixlore.dev>
In-Reply-To: <591097.rc4731594390@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev> <591097.rc4731594390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097#discussion_r4758666731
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

Fair enough
