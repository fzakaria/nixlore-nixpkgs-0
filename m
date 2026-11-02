From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 6.0.2 -> 6.0.3
Date: Mon, 02 Nov 2026 13:59:21 +0000
Message-ID: <582194.rc4443260377@nixpkgs.nixlore.dev>
In-Reply-To: <582194.patch.62cece41edc9@nixpkgs.nixlore.dev>
References: <582194@nixpkgs.nixlore.dev> <582194.patch.62cece41edc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582194#discussion_r4443260377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_12;
>      fetcherVersion = 4;
> -    hash = "sha256-xR/EF60lVBsITKgH7wCM2wHM46PFQevD51KfCENSUH4=";
> +    hash = "sha256-0FWTN4KeEkF5q2AFYqlWQ6UC210ia229VxZ7JQRKa0c=";

Probably a casing difference:

```
   error: hash mismatch in fixed-output derivation '/nix/store/z5516smxp73j0ykjxhwjs833jlj4msdv-typescript-language-server-pnpm-deps.drv':
           specified: sha256-0FWTN4KeEkF5q2AFYqlWQ6UC210ia229VxZ7JQRKa0c=
              got:    sha256-jYcsQqPypZGqCUz+ls0XnbOhMncPDbwt9vTP7sJk9Ck=
  error: Cannot build '/nix/store/98a7if4yfplmg2893q85yfpiwqnybqva-typescript-language-server-6.0.3.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/kf39gad7c83b2xvs8pp9bgzr0q75kckb-typescript-language-server-6.0.3
  1 package failed to build:
  typescript-language-server
  
  error: build log of '/nix/store/98a7if4yfplmg2893q85yfpiwqnybqva-typescript-language-server-6.0.3.drv^*' is not available
```
