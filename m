From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crossplane: migrate to pyproject
Date: Sat, 01 Aug 2026 20:57:46 +0000
Message-ID: <522354.rc3696619620@nixpkgs.nixlore.dev>
In-Reply-To: <522354.patch.3d4036773fb2@nixpkgs.nixlore.dev>
References: <522354@nixpkgs.nixlore.dev> <522354.patch.3d4036773fb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522354#discussion_r3696619620
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossplane/default.nix b/pkgs/development/python-modules/crossplane/default.nix
> @@ -3,20 +3,23 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "crossplane";
>    version = "0.5.8";
> -  format = "setuptools";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
