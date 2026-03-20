From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask-gateway: fix build
Date: Fri, 20 Mar 2026 10:28:02 +0000
Message-ID: <501429.rc2965010103@nixpkgs.nixlore.dev>
In-Reply-To: <501429.patch.9e8d8485af99@nixpkgs.nixlore.dev>
References: <501429@nixpkgs.nixlore.dev> <501429.patch.9e8d8485af99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501429#discussion_r2965010103
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>  
>    sourceRoot = "${src.name}/dask-gateway";
>  
> -  nativeBuildInputs = [ setuptools ];
> +  nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
