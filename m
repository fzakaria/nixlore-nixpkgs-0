From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geojson: fix build for python3.14
Date: Thu, 15 Jan 2026 13:40:41 +0000
Message-ID: <480336.rc2694436489@nixpkgs.nixlore.dev>
In-Reply-To: <480336.patch.cd70bc8fdd3d@nixpkgs.nixlore.dev>
References: <480336@nixpkgs.nixlore.dev> <480336.patch.cd70bc8fdd3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480336#discussion_r2694436489
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -30,5 +39,6 @@ buildPythonPackage rec {
>      description = "Python bindings and utilities for GeoJSON";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ oxzi ];
> +    teams = [ lib.teams.geospatial ];

Good point, thanks for adding us as maintainer.
