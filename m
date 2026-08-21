From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ipykernel: 7.1.0 -> 7.3.0
Date: Fri, 21 Aug 2026 06:51:44 +0000
Message-ID: <553922.rc3827994659@nixpkgs.nixlore.dev>
In-Reply-To: <553922.patch.d3153adbd452@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev> <553922.patch.d3153adbd452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922#discussion_r3827994659
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-client/default.nix b/pkgs/development/python-modules/jupyter-client/default.nix
> @@ -8,17 +8,18 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "jupyter-client";
> -  version = "8.8.0";
> +  version = "8.9.1";
>    pyproject = true;

```suggestion
  pyproject = true;
   __structuredAttrs = true;
```
