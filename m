From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 13:38:28 +0000
Message-ID: <554040.rc3813468909@nixpkgs.nixlore.dev>
In-Reply-To: <554040.patch.bc0e51248fa2@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev> <554040.patch.bc0e51248fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3813468909
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -856,6 +856,12 @@ dont-distribute-packages:
>    # Depends on shine, which is a ghcjs project.
>    - shine-varying
>  
> +  # these packages are deprecated or unmaintained upstream
> +  # TODO: fully exclude. See:
> +  # - https://github.com/NixOS/cabal2nix/pull/667
> +  # - https://github.com/NixOS/nixpkgs/pull/441204
> +  - nixfmt # 2026-08-18 maintained versions are not released on hackage

> Should be possible to remove the package outright in the future with https://github.com/NixOS/cabal2nix/pull/667, but we're currently a bit swamped with a lot of stuff going on.

> You'd have to finish #441204 or convince me to do it ;)

Added refs in a TODO 🙂
