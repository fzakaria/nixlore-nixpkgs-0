From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytaglib: 3.0.1 -> 3.1.0
Date: Sat, 06 Dec 2025 23:44:56 +0000
Message-ID: <463204.rc2595670582@nixpkgs.nixlore.dev>
In-Reply-To: <463204.patch.9a311d38920e@nixpkgs.nixlore.dev>
References: <463204@nixpkgs.nixlore.dev> <463204.patch.9a311d38920e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463204#discussion_r2595670582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pytaglib";
> -  version = "3.0.1";
> +  version = "3.1.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system`
