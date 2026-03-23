From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.jax: 0.8.2 -> 0.9.2
Date: Mon, 23 Mar 2026 18:02:42 +0000
Message-ID: <482118.rc2976687122@nixpkgs.nixlore.dev>
In-Reply-To: <482118.rc2976510780@nixpkgs.nixlore.dev>
References: <482118@nixpkgs.nixlore.dev> <482118.rc2976510780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118#discussion_r2976687122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-export/default.nix b/pkgs/development/python-modules/orbax-export/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "orbax-export";
> +  version = "0.0.8";
> +  pyproject = true;
> +
> +  src = fetchPypi {

The tags there don't match `orbax-export`'s Pypi releases.
