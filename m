From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlparams: init at 6.2.0
Date: Wed, 17 Jun 2026 19:48:52 +0000
Message-ID: <532393.rc3431016599@nixpkgs.nixlore.dev>
In-Reply-To: <532393.patch.1baaebca9486@nixpkgs.nixlore.dev>
References: <532393@nixpkgs.nixlore.dev> <532393.patch.1baaebca9486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532393#discussion_r3431016599
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlparams/default.nix b/pkgs/development/python-modules/sqlparams/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sqlparams";
> +  version = "6.2.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Is it possible to fetch it from [github](https://github.com/cpburnz/python-sqlparams)? It's generally preferred over fetching from pypi
