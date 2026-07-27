From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-add: update patch
Date: Mon, 27 Jul 2026 19:02:52 +0000
Message-ID: <543503.rc3660105033@nixpkgs.nixlore.dev>
In-Reply-To: <543503.patch.a05b62f7560c@nixpkgs.nixlore.dev>
References: <543503@nixpkgs.nixlore.dev> <543503.patch.a05b62f7560c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543503#discussion_r3660105033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -295,8 +295,8 @@ with haskellLib;
>    cabal-add = appendPatches [
>      (pkgs.fetchpatch {
>        name = "cabal-add-absolute-build-tool-paths.patch";
> -      url = "https://github.com/Bodigrim/cabal-add/commit/3b94b0175c294c2d0a30b6d8da3f56189216816c.patch";
> -      hash = "sha256-4Nbro9Gl+RC78yprO8fYG/IWS7QvJPd0dKqSZb5jq9k=";
> +      url = "https://github.com/Bodigrim/cabal-add/commit/61ffe8217a8d2df954fbcb20fecb45546adb4347.patch";

The master branch has this commit now:


```suggestion
      url = "https://github.com/Bodigrim/cabal-add/commit/24c3a08cedf68a4f66e1265c7bde55043b859321.patch";
```
