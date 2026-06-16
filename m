From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlab: 4.5.7 -> 4.5.8
Date: Tue, 16 Jun 2026 16:53:37 +0000
Message-ID: <532374.rc3422548109@nixpkgs.nixlore.dev>
In-Reply-To: <532374.patch.10cac15763a9@nixpkgs.nixlore.dev>
References: <532374@nixpkgs.nixlore.dev> <532374.patch.10cac15763a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532374#discussion_r3422548109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -21,16 +21,16 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "jupyterlab";
> -  version = "4.5.7";
> +  version = "4.5.8";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
