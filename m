From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupy: 13.3.0 -> 13.5.1
Date: Sat, 23 Aug 2025 01:30:24 +0000
Message-ID: <428078.rc2295003604@nixpkgs.nixlore.dev>
In-Reply-To: <428078.patch.f88adefe4b27@nixpkgs.nixlore.dev>
References: <428078@nixpkgs.nixlore.dev> <428078.patch.f88adefe4b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428078#discussion_r2295003604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -58,7 +58,7 @@ let
>  in
>  buildPythonPackage rec {
>    pname = "cupy";
> -  version = "13.3.0";
> +  version = "13.5.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system` as well as `dependencies`.
