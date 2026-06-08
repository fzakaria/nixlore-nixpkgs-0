From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umap: switch to finalAttrs, add strictDeps and structuredAttrs, add umapDeps to fix eval
Date: Mon, 08 Jun 2026 20:36:23 +0000
Message-ID: <529600.rc3376193907@nixpkgs.nixlore.dev>
In-Reply-To: <529600.patch.1d6bde6467fb@nixpkgs.nixlore.dev>
References: <529600@nixpkgs.nixlore.dev> <529600.patch.1d6bde6467fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529600#discussion_r3376193907
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
> @@ -57,6 +41,29 @@ python.pkgs.buildPythonApplication rec {
>      ]
>      ++ django-storages.optional-dependencies.s3;

Why is it necessary to move this expression out? Also, could you remove these numbered comments?
