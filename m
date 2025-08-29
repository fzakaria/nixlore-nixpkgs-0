From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plum-py: 0.8.6 -> 0.8.7
Date: Fri, 29 Aug 2025 23:39:30 +0000
Message-ID: <438398.rc2311674109@nixpkgs.nixlore.dev>
In-Reply-To: <438398.patch.f5a072ab53af@nixpkgs.nixlore.dev>
References: <438398@nixpkgs.nixlore.dev> <438398.patch.f5a072ab53af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438398#discussion_r2311674109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "plum-py";
> -  version = "0.8.6";
> +  version = "0.8.7";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system`
