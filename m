From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: 0.21.1 -> 0.31.0
Date: Fri, 10 Apr 2026 21:35:35 +0000
Message-ID: <492667.rc3066853580@nixpkgs.nixlore.dev>
In-Reply-To: <492667.rc3066584751@nixpkgs.nixlore.dev>
References: <492667@nixpkgs.nixlore.dev> <492667.rc3066584751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492667#discussion_r3066853580
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -1,22 +1,21 @@
> [...]
>    lib,
> -  stdenv,
> +  pkgsStatic,
>    fetchFromGitHub,
> -  rustPlatform,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {

this is documented in the rcp project:
https://github.com/wykurz/rcp?tab=readme-ov-file#static-musl-builds
