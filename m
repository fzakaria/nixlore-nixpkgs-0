From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [staging-next] python3Packages: various updates & fixes
Date: Thu, 02 Jul 2026 18:04:05 +0000
Message-ID: <537770.rc3515193977@nixpkgs.nixlore.dev>
In-Reply-To: <537770.r4620083572@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev> <537770.r4620083572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770#discussion_r3515193977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -89,6 +89,10 @@ buildPythonPackage (finalAttrs: {
>    ]
>    ++ finalAttrs.finalPackage.passthru.optional-dependencies.cli;
>  
> +  pytestFlags = [
> +    "-Wignore::DeprecationWarning"

Please remove this @mweinelt .
