From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-hoverxref: 1.3.0 -> 1.5.0
Date: Fri, 29 Aug 2025 23:37:22 +0000
Message-ID: <438402.rc2311672864@nixpkgs.nixlore.dev>
In-Reply-To: <438402.patch.a5c0180ff5c9@nixpkgs.nixlore.dev>
References: <438402@nixpkgs.nixlore.dev> <438402.patch.a5c0180ff5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438402#discussion_r2311672864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-hoverxref/default.nix b/pkgs/development/python-modules/sphinx-hoverxref/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "sphinx-hoverxref";
> -  version = "1.3.0";
> +  version = "1.5.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
and use `build-system`, `dependencies`
