From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysfcgal: init at 2.2.0
Date: Mon, 09 Feb 2026 06:52:32 +0000
Message-ID: <488613.rc2780919825@nixpkgs.nixlore.dev>
In-Reply-To: <488613.patch.93afc5107575@nixpkgs.nixlore.dev>
References: <488613@nixpkgs.nixlore.dev> <488613.patch.93afc5107575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488613#discussion_r2780919825
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  sfcgal,
> +
> +  setuptools,
> +  wheel,
> +  cffi,
> +
> +  pytestCheckHook,
> +  icontract,

This is very subjective, I would sort dependencies is this logical/alphabetical order.

```suggestion
  lib,
  buildPythonPackage,
  fetchFromGitLab,
  pytestCheckHook,

  cffi,
  icontract,
  setuptools,
  sfcgal,
  wheel,
```
