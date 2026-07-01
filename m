From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/customisation: add overrideVariant to preserve API in by-name migrations, fix formatting in docstring
Date: Wed, 01 Jul 2026 22:02:59 +0000
Message-ID: <537454.rc3509286287@nixpkgs.nixlore.dev>
In-Reply-To: <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev> <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454#discussion_r3509286287
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -877,7 +917,7 @@ rec {
>          # Inherit the __functionArgs from the base build helper
>          optionalAttrs inheritFunctionArgs (removeAttrs (functionArgs constructDrv) excludeDrvArgNames)
>          # Recover the __functionArgs from the derived build helper
> -        // functionArgs (extendDrvArgs { })
> +        # // functionArgs (extendDrvArgs { })

Accidental? Intentional?
