From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zarr: remove useless optional-dependencies
Date: Sun, 15 Mar 2026 21:14:24 +0000
Message-ID: <500175.rc2937361840@nixpkgs.nixlore.dev>
In-Reply-To: <500175.rc2937164038@nixpkgs.nixlore.dev>
References: <500175@nixpkgs.nixlore.dev> <500175.rc2937164038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500175#discussion_r2937361840
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -94,67 +73,21 @@ buildPythonPackage (finalAttrs: {
> [...]
>    nativeCheckInputs = [
> +    hypothesis
> +    numpydoc
> +    pytest-asyncio
>      pytestCheckHook
> +    tomlkit
>    ]
> -  ++ finalAttrs.finalPackage.passthru.optional-dependencies.cli

> I didn't remove this line?

The diff says you removed `optional-dependencies.cli`...
