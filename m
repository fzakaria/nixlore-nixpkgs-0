From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/fixed-point-arguments: add an example of wrapping with transformDrv and miscelaneous fixes
Date: Tue, 07 Jul 2026 11:23:53 +0000
Message-ID: <537881.rc3535974209@nixpkgs.nixlore.dev>
In-Reply-To: <537881.rc3519805314@nixpkgs.nixlore.dev>
References: <537881@nixpkgs.nixlore.dev> <537881.rc3519805314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537881#discussion_r3535974209
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -65,3 +74,72 @@ To apply extra changes to the result derivation, pass `transformDrv` to `lib.ext
>  ```nix
>  lib.customisation.extendMkDerivation { transformDrv = drv: /...; }
>  ```
> +
> +For example, `buildPythonPackage` uses `lib.extendMkDerivation`'s `transformDrv` to apply `toPythonModule` to the result derivation.

Addressed.
