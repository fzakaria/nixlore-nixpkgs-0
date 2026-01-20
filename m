From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.py-libzfs: 24.04.0 -> 25.10.1
Date: Tue, 20 Jan 2026 16:24:33 +0000
Message-ID: <481999.rc2709110511@nixpkgs.nixlore.dev>
In-Reply-To: <481999.patch.2f2bf625055e@nixpkgs.nixlore.dev>
References: <481999@nixpkgs.nixlore.dev> <481999.patch.2f2bf625055e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481999#discussion_r2709110511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
> @@ -10,21 +10,17 @@
>  
>  buildPythonPackage rec {
>    pname = "py-libzfs";
> -  version = "24.04.0";
> +  version = "25.10.1";
>    format = "setuptools";

Using `pyproject = true` doesn't work:
```
libzfs.c:750:10: fatal error: libzfs.h: No such file or directory
  750 | #include "libzfs.h"
      |          ^~~~~~~~~~
```
