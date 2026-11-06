From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-check-deps: fix build by adding system libs
Date: Fri, 06 Nov 2026 07:58:06 +0000
Message-ID: <583855.rc4490250734@nixpkgs.nixlore.dev>
In-Reply-To: <583855.patch.a9dc3058ec62@nixpkgs.nixlore.dev>
References: <583855@nixpkgs.nixlore.dev> <583855.patch.a9dc3058ec62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583855#discussion_r4490250734
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-check-deps/package.nix b/pkgs/by-name/ni/nix-check-deps/package.nix
> @@ -2,13 +2,17 @@
> [...]
> +  pkg-config,
> +  zstd,
>    unstableGitUpdater,
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "nix-check-deps";
>    version = "0-unstable-2025-04-09";

Note: this is slightly old, missing e.g. https://github.com/GrimmTheShrimp/nix-check-deps/commit/fedd417e1ff023494f54dd5cf22ed83d4545da70, update script could make sense here (this is mostly why i use the version from my flake rather than nixpkgs, even if nixpkgs would be easier were it up to date)
