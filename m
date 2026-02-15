From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keyboard: 0.13.5 -> 0.13.5-unstable-2023-01-31
Date: Sun, 15 Feb 2026 17:02:06 +0000
Message-ID: <486739.rc2809706918@nixpkgs.nixlore.dev>
In-Reply-To: <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
References: <486739@nixpkgs.nixlore.dev> <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486739#discussion_r2809706918
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
> @@ -4,16 +4,18 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "keyboard";
> -  version = "0.13.5";
> +  version = "0.13.5-unstable-2023-01-31";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
