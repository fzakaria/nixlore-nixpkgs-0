From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastapi: 0.136.3 -> 0.139.0
Date: Thu, 09 Jul 2026 17:15:31 +0000
Message-ID: <538958.rc3553491547@nixpkgs.nixlore.dev>
In-Reply-To: <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
References: <538958@nixpkgs.nixlore.dev> <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538958#discussion_r3553491547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
> @@ -38,16 +38,18 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "fastapi";
> -  version = "0.136.3";
> +  version = "0.139.0";
>    pyproject = true;
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
That's the default for Python packages.
