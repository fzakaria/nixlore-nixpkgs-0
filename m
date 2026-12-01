From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hooky: 1.0.7 -> 1.0.10
Date: Tue, 01 Dec 2026 08:27:47 +0000
Message-ID: <591097.rc4751197718@nixpkgs.nixlore.dev>
In-Reply-To: <591097.rc4731594390@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev> <591097.rc4731594390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097#discussion_r4751197718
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

Standard practice, I believe, in Nixpkgs is to always try to build with the default version and only pin a specific version when that doesn't work. Just because upstream builds with 9.12, does not imply we shouldn't even be trying to build it with 9.14 in the future.
