From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Sun, 17 Aug 2025 16:54:02 +0000
Message-ID: <433722.rc2280949362@nixpkgs.nixlore.dev>
In-Reply-To: <433722.rc2280901647@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.rc2280901647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2280949362
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -31,6 +31,7 @@ default-package-overrides:
>    - hiedb < 0.7
>    # 2025-08-03: need to match stackage version of hosc
>    - hsc3 >= 0.21 && < 0.22
> +  - liquid-fixpoint

We build all of hackage by default. Config is only needed to pick another version than the latest one.
