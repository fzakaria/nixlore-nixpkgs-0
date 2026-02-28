From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 12:05:34 +0000
Message-ID: <495166.rc2867414027@nixpkgs.nixlore.dev>
In-Reply-To: <495166.r3870402950@nixpkgs.nixlore.dev>
References: <495166@nixpkgs.nixlore.dev> <495166.r3870402950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495166#discussion_r2867414027
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix b/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation {
> +  pname = "colorfuldarkglobal6-kde";
> +  version = "20260129";
> +
> +  src = fetchgit {

please use `fetchFromGitHub`
