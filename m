From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 12:17:39 +0000
Message-ID: <505221.rc3021718509@nixpkgs.nixlore.dev>
In-Reply-To: <505221.r4043776217@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.r4043776217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3021718509
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -33,8 +33,13 @@ default-package-overrides:
>    - egison-pattern-src-th-mode < 0.2.2
>    - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
>    - futhark-server == 1.3.0.0 # required by futhark-0.25.36
> -  # 2026-01-30: Needs to match hasql from Stackage LTS 24
> -  - hasql-notifications < 0.2.5.0
> +  # 2026-03-31: Update hasql ecosystem to 1.10.x (needed by hasql-mapping, IHP)

Don't add lower bounds to `main.yaml`, they do nothing.
