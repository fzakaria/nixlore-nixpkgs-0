From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Fri, 25 Sep 2026 12:11:34 +0000
Message-ID: <566770.rc4104346025@nixpkgs.nixlore.dev>
In-Reply-To: <566770.r5317409333@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.r5317409333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4104346025
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflags/package.nix b/pkgs/by-name/pr/prideflags/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  ...
> +}:
> +stdenv.mkDerivation {
> +  pname = "prideflags";

the binary's name is `prideflag` (without the `s` at the end), the name should probably be set to that? you could also possibly patch the makefile to output the binary at `prideflags` but imo it's better to stick to what upstream does
