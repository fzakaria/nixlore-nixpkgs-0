From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zarr: remove useless optional-dependencies
Date: Sun, 15 Mar 2026 21:21:15 +0000
Message-ID: <500175.rc2937370017@nixpkgs.nixlore.dev>
In-Reply-To: <500175.rc2937162982@nixpkgs.nixlore.dev>
References: <500175@nixpkgs.nixlore.dev> <500175.rc2937162982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500175#discussion_r2937370017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -94,67 +73,21 @@ buildPythonPackage (finalAttrs: {
> [...]
> -        numpydoc
> -        hypothesis
> -        # From some reason the existence of pytest-xdist makes the tests fail
> -        # depending on $NIX_BUILD_CORES
> -        #pytest-xdist
> -        packaging
> -        tomlkit
> -        uv

Makes sense. I added it back.
