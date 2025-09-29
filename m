From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.fastcore: 1.8.11 -> 1.8.12
Date: Mon, 29 Sep 2025 12:39:01 +0000
Message-ID: <447144.rc2387793256@nixpkgs.nixlore.dev>
In-Reply-To: <447144.patch.6d2c9bc025ea@nixpkgs.nixlore.dev>
References: <447144@nixpkgs.nixlore.dev> <447144.patch.6d2c9bc025ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447144#discussion_r2387793256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "fastcore";
> -  version = "1.8.11";
> +  version = "1.8.12";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
or remove
