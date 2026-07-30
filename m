From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.css-parser: enable tests
Date: Thu, 30 Jul 2026 22:50:50 +0000
Message-ID: <543632.rc3686792550@nixpkgs.nixlore.dev>
In-Reply-To: <543632.patch.50c67d6ef140@nixpkgs.nixlore.dev>
References: <543632@nixpkgs.nixlore.dev> <543632.patch.50c67d6ef140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543632#discussion_r3686792550
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/css-parser/default.nix b/pkgs/development/python-modules/css-parser/default.nix
> @@ -2,21 +2,23 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "css-parser";
>    version = "1.0.10";
> -  format = "setuptools";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
while we're there
