From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hooky: 1.0.7 -> 1.0.10
Date: Sun, 29 Nov 2026 13:34:55 +0000
Message-ID: <591097.rc4731594390@nixpkgs.nixlore.dev>
In-Reply-To: <591097.patch.e22a8d04d728@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev> <591097.patch.e22a8d04d728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097#discussion_r4731594390
X-GitHub-Login: wolfgangwalther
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

This is already the case, master is on GHC 9.12 now.
