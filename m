From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: 3.3.0 -> 5.1.0
Date: Fri, 27 Feb 2026 09:35:03 +0000
Message-ID: <494180.rc2863415790@nixpkgs.nixlore.dev>
In-Reply-To: <494180.patch.950fb1481288@nixpkgs.nixlore.dev>
References: <494180@nixpkgs.nixlore.dev> <494180.patch.950fb1481288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494180#discussion_r2863415790
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -31,12 +34,23 @@ buildPythonPackage {
> [...]
> +  buildInputs = [
> +    eigen
> +  ];
> +
>    pythonImportsCheck = [ "mathutils" ];
>  
> +  # no tests
> +  doCheck = false;

https://gitlab.com/ideasman42/blender-mathutils/-/blob/master/tests/python/bl_pyapi_mathutils.py?ref_type=heads
