From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zarr: remove useless optional-dependencies
Date: Sun, 15 Mar 2026 21:13:50 +0000
Message-ID: <500175.rc2937361157@nixpkgs.nixlore.dev>
In-Reply-To: <500175.rc2937162982@nixpkgs.nixlore.dev>
References: <500175@nixpkgs.nixlore.dev> <500175.rc2937162982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500175#discussion_r2937361157
X-GitHub-Login: doronbehar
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

> cause the tests work without

But if you'd look at the log, you'd see that some tests are skipped because `uv` is not available, and I wish these tests to not be skipped.
