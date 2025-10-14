From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dask-awkward: mark as broken for dask > 2025.4.0
Date: Tue, 14 Oct 2025 16:35:04 +0000
Message-ID: <446595.rc2429796232@nixpkgs.nixlore.dev>
In-Reply-To: <446595.patch.ec566f25f586@nixpkgs.nixlore.dev>
References: <446595@nixpkgs.nixlore.dev> <446595.patch.ec566f25f586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446595#discussion_r2429796232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
> @@ -88,5 +88,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/dask-contrib/dask-awkward/releases/tag/${src.tag}";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ veprbl ];
> +    # dask >=2023.04.0,<2025.4.0

```suggestion
    # https://github.com/dask-contrib/dask-awkward/pull/582
```
