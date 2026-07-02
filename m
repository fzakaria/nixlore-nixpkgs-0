From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sharedmem: migrate to pyproject
Date: Thu, 02 Jul 2026 11:32:29 +0000
Message-ID: <537709.rc3512671274@nixpkgs.nixlore.dev>
In-Reply-To: <537709.patch.b5dfc33f8168@nixpkgs.nixlore.dev>
References: <537709@nixpkgs.nixlore.dev> <537709.patch.b5dfc33f8168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537709#discussion_r3512671274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sharedmem/default.nix b/pkgs/development/python-modules/sharedmem/default.nix
> @@ -2,26 +2,33 @@
> [...]
>    fetchPypi,
>    lib,
> +  setuptools,
>    numpy,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {

```suggestion
```
