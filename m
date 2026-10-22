From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.6.0 -> 4.7.0
Date: Thu, 22 Oct 2026 17:57:57 +0000
Message-ID: <564546.rc4351734670@nixpkgs.nixlore.dev>
In-Reply-To: <564546.rc4347948943@nixpkgs.nixlore.dev>
References: <564546@nixpkgs.nixlore.dev> <564546.rc4347948943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564546#discussion_r4351734670
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -55,7 +56,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>  
>    src = fetchPypi {
>      inherit (finalAttrs) pname version;
> -    hash = "sha256-yxxZcg61aTicC6dNFPUjUbVzr0ifIwAyocnzFPi6t/4=";
> +    hash = "sha256-+OIPaCyaq9AAvPSn7Yqm9HPBrf7MyuNOwk6CPRVvSvA=";
>    };

We apparently can, as long as we move `pyproject.toml` and `README.rst` to the root. Updated.
