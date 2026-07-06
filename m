From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastapi: 0.136.3 -> 0.139.0
Date: Mon, 06 Jul 2026 13:12:30 +0000
Message-ID: <538958.rc3529141894@nixpkgs.nixlore.dev>
In-Reply-To: <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
References: <538958@nixpkgs.nixlore.dev> <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538958#discussion_r3529141894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
> @@ -38,16 +38,16 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "fastapi";
> -  version = "0.136.3";
> +  version = "0.139.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
If you don't mind.
