From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.leveldb-haskell: remove override
Date: Mon, 31 Aug 2026 21:33:23 +0000
Message-ID: <558557.rc3898574957@nixpkgs.nixlore.dev>
In-Reply-To: <558557.patch.28a242bfd60a@nixpkgs.nixlore.dev>
References: <558557@nixpkgs.nixlore.dev> <558557.patch.28a242bfd60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558557#discussion_r3898574957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -424,7 +424,7 @@ with haskellLib;
>    }) super.lifted-base;
>  
>    leveldb-haskell = overrideCabal (drv: {
> -    version = "2024-05-05-unstable";
> +    version = "0.6.5.1-unstable-2024-06-04";

At the relevant commit, the version was still 0.6.5, not 0.6.5.1:

https://github.com/kim/leveldb-haskell/blob/3a505f3a7de0f5d14463538d7c2c9a9881a60eb9/leveldb-haskell.cabal#L2

However, since 0.6.5.1 has been released now, I guess we can just remove the whole leveldb-haskell override instead.
