From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask-glm: fixes
Date: Mon, 21 Sep 2026 20:23:02 +0000
Message-ID: <565343.rc4066095316@nixpkgs.nixlore.dev>
In-Reply-To: <565343.patch.5805d420a03c@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev> <565343.patch.5805d420a03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343#discussion_r4066095316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
> @@ -24,15 +24,15 @@
>    pytestCheckHook,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "dask-ml";
>    version = "2025.1.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
