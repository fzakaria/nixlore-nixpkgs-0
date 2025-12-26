From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.elm-street: fix build, unmark broken
Date: Fri, 26 Dec 2025 11:35:30 +0000
Message-ID: <470951.rc2648070604@nixpkgs.nixlore.dev>
In-Reply-To: <470951.rc2620850629@nixpkgs.nixlore.dev>
References: <470951@nixpkgs.nixlore.dev> <470951.rc2620850629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470951#discussion_r2648070604
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -214346,8 +214346,8 @@ self: {
>      }:
>      mkDerivation {
>        pname = "elm-street";
> -      version = "0.2.2.1";
> -      sha256 = "0hn3fxpmrwb162r8diijg0dp3rpz241nizdcbclq8friii13c3m4";
> +      version = "0.2.2.2";
> +      sha256 = "17b44glmry1cm04jwqgsxvi2kq8jmgccwlinq4r95gs0qlchzllx";

Hackage is now bumped on haskell-updates, so you can rebase.
