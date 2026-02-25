From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gdal: init at 0.11.0
Date: Wed, 25 Feb 2026 10:54:56 +0000
Message-ID: <474700.rc2852308103@nixpkgs.nixlore.dev>
In-Reply-To: <474700.rc2650564188@nixpkgs.nixlore.dev>
References: <474700@nixpkgs.nixlore.dev> <474700.rc2650564188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474700#discussion_r2852308103
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gdal/default.nix b/pkgs/development/ocaml-modules/gdal/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  buildDunePackage,
> +  ctypes-foreign,
> +  fetchFromGitHub,
> +  lib,
> +  pkgs,

Fixed.
