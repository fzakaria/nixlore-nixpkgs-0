From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [staging-next] python3Packages: various updates & fixes
Date: Thu, 02 Jul 2026 16:33:25 +0000
Message-ID: <537770.rc3514657182@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770#discussion_r3514657182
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

This won't be needed with https://github.com/NixOS/nixpkgs/pull/534597  that should reach `staging-next` at some point.
