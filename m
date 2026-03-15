From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zarr: remove useless optional-dependencies
Date: Sun, 15 Mar 2026 18:54:11 +0000
Message-ID: <500175.rc2937162194@nixpkgs.nixlore.dev>
In-Reply-To: <500175.patch.fb324c3b7ce1@nixpkgs.nixlore.dev>
References: <500175@nixpkgs.nixlore.dev> <500175.patch.fb324c3b7ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500175#discussion_r2937162194
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -94,67 +73,21 @@ buildPythonPackage (finalAttrs: {
> [...]
> -        rich
> -        s3fs
> -        astroid
> -        #pytest
> -      ]
> -      ++ mkdocs-material.optional-dependencies.imaging
> -      ++ lib.optionals (markdown-exec != null) markdown-exec.optional-dependencies.ansi
> -      ++ numcodecs.optional-dependencies.msgpack;

Why is this useless? I see many such declarations through out `pkgs/development/python-modules/*/default.nix`...
