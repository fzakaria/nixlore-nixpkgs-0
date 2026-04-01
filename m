From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 12:56:41 +0000
Message-ID: <505221.rc3021930619@nixpkgs.nixlore.dev>
In-Reply-To: <505221.rc3021721333@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.rc3021721333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3021930619
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -100,11 +109,15 @@ extra-packages:
>    - happy == 1.20.*                     # for ghc-lib-parser == 9.6.*
>    - hashable < 1.5                      # 2025-07-30: hashable >= 1.5 requires GHC >= 9.6
>    - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
> +  - hasql == 1.9.3.1                    # 2026-03-31: preserve Stackage LTS 24 version

the old version is still needed by postgrest, they haven't updated to latest hasql yet (it has quite a few breaking changes)
