From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:08:49 +0000
Message-ID: <495715.rc2877352237@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.bca421cab4f5@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.bca421cab4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877352237
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shabnam-fonts/package.nix b/pkgs/by-name/sh/shabnam-fonts/package.nix
> @@ -1,18 +1,18 @@
>  {
> -  lib,
> -  stdenvNoCC,
>    fetchFromGitHub,
>    installFonts,
> +  lib,
> +  stdenvNoCC,

As said before, this is a complete diff noise.
