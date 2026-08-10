From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamos-devkit: 0.20240216.0 -> 0.20260803.0
Date: Mon, 10 Aug 2026 21:59:12 +0000
Message-ID: <551182.rc3753714171@nixpkgs.nixlore.dev>
In-Reply-To: <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
References: <551182@nixpkgs.nixlore.dev> <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551182#discussion_r3753714171
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamos-devkit/package.nix b/pkgs/by-name/st/steamos-devkit/package.nix
> @@ -7,24 +7,26 @@
> [...]
>  let
> -  # steamos-devkit requires a build of the unreleased pyimgui 2.0 branch, move to pythonPackages when 2.0 is released.
> +  # see pyproject.toml in steamos-devkit
>    pyimgui = python3.pkgs.buildPythonPackage {
>      pname = "pyimgui";
> -    version = "2.0.0";
> +    version = "2.0.0-dev";
>      format = "setuptools";

```suggestion
    pyproject = true;
```
and use `build-system`
