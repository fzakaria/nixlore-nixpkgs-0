From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nc_py_api: init at 0.31.0
Date: Sat, 12 Sep 2026 09:51:30 +0000
Message-ID: <557391.rc3995855400@nixpkgs.nixlore.dev>
In-Reply-To: <557391.patch.bb3956c11daa@nixpkgs.nixlore.dev>
References: <557391@nixpkgs.nixlore.dev> <557391.patch.bb3956c11daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557391#discussion_r3995855400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nc_py_api/default.nix b/pkgs/development/python-modules/nc_py_api/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  # tests
> +  pytest-asyncio,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "nc_py_api";

Normalize, also the attribute name.
