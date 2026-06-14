From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umap: switch to finalAttrs, add strictDeps and structuredAttrs, add umapDeps to fix eval
Date: Sun, 14 Jun 2026 01:49:01 +0000
Message-ID: <529600.rc3408875743@nixpkgs.nixlore.dev>
In-Reply-To: <529600.rc3376193907@nixpkgs.nixlore.dev>
References: <529600@nixpkgs.nixlore.dev> <529600.rc3376193907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529600#discussion_r3408875743
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
> @@ -57,6 +41,29 @@ python.pkgs.buildPythonApplication rec {
>      ]
>      ++ django-storages.optional-dependencies.s3;

`finalAttrs.passthru.dependencies` should work, though.
