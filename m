From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.haskell-language-server: build with cabal-install 3.14
Date: Sat, 05 Sep 2026 11:18:51 +0000
Message-ID: <546105.rc3940419974@nixpkgs.nixlore.dev>
In-Reply-To: <546105.rc3940399834@nixpkgs.nixlore.dev>
References: <546105@nixpkgs.nixlore.dev> <546105.rc3940399834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546105#discussion_r3940419974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -89,6 +89,15 @@ with haskellLib;
>      Cabal = self.Cabal_3_14_2_0;
>    };
>  
> +  cabal-install_3_14_2_0 = unmarkBroken (

I don't know either, but hackage-packages.nix has `broken = true` for it... for the unversioned cabal-install as well. It's just set to `broken = false` in `configuration-nix.nix`.
