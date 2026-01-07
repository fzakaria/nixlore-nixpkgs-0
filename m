From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nestedtext: 3.7 -> 3.8
Date: Wed, 07 Jan 2026 12:11:57 +0000
Message-ID: <474706.rc2668194956@nixpkgs.nixlore.dev>
In-Reply-To: <474706.patch.2881aa59c825@nixpkgs.nixlore.dev>
References: <474706@nixpkgs.nixlore.dev> <474706.patch.2881aa59c825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474706#discussion_r2668194956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "nestedtext";
> -  version = "3.7";
> +  version = "3.8";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
