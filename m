From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: add baseline release
Date: Wed, 01 Oct 2025 03:45:28 +0000
Message-ID: <441599.rc2393382302@nixpkgs.nixlore.dev>
In-Reply-To: <441599.patch.28f238964844@nixpkgs.nixlore.dev>
References: <441599@nixpkgs.nixlore.dev> <441599.patch.28f238964844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441599#discussion_r2393382302
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
> @@ -1,153 +1,36 @@
> [...]
> +{ callPackage, fetchurl }:
>  
> -stdenvNoCC.mkDerivation rec {
> +let
> +  buildBun = callPackage ./bun.nix { };
> +in
> +buildBun rec {
>    version = "1.2.22";

This version will update when you rebase including sources
