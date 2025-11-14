From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypandoc: 1.13 -> 1.16.2
Date: Fri, 14 Nov 2025 14:54:19 +0000
Message-ID: <461600.rc2527797292@nixpkgs.nixlore.dev>
In-Reply-To: <461600.patch.275ed41e416f@nixpkgs.nixlore.dev>
References: <461600@nixpkgs.nixlore.dev> <461600.patch.275ed41e416f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461600#discussion_r2527797292
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pypandoc";
> -  version = "1.13";
> +  version = "1.16.2";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
and use `build-system`
