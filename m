From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhive-integration: 1.0.2 -> 1.0.3
Date: Thu, 28 Aug 2025 18:02:08 +0000
Message-ID: <437929.rc2308165123@nixpkgs.nixlore.dev>
In-Reply-To: <437929.patch.c73f30b06e46@nixpkgs.nixlore.dev>
References: <437929@nixpkgs.nixlore.dev> <437929.patch.c73f30b06e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437929#discussion_r2308165123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhive-integration/default.nix b/pkgs/development/python-modules/pyhive-integration/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyhive-integration";
> -  version = "1.0.2";
> +  version = "1.0.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.10";
```
https://github.com/Pyhass/Pyhiveapi/blob/v1.0.3/setup.cfg#L25
