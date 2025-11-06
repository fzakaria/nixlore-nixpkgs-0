From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.extendMkDerivation: add argument excludeFunctionArgNames and improve argument documentation
Date: Thu, 06 Nov 2025 15:29:36 +0000
Message-ID: <459124.rc2499461318@nixpkgs.nixlore.dev>
In-Reply-To: <459124.rc2498999581@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev> <459124.rc2498999581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124#discussion_r2499461318
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -763,11 +763,12 @@ rec {
> [...]
>  
>      `extendMkDerivation`-specific configurations
> -    : `constructDrv`: Base build helper, the `mkDerivation`-like build helper to extend.
> -    : `excludeDrvArgNames`: Argument names not to pass from the input fixed-point arguments to `constructDrv`. Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.
> -    : `extendDrvArgs` : An extension (overlay) of the argument set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
> -    : `inheritFunctionArgs`: Whether to inherit `__functionArgs` from the base build helper (default to `true`).
> -    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`).
> +    : `constructDrv` (required): Base build helper, the `mkDerivation`-like build helper to extend.

That's wonderful! I had been looking for nested definition list syntax since authoring this documentation, but failed to find one.
