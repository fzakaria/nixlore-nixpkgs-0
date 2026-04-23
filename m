From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix lib lookups
Date: Thu, 23 Apr 2026 22:51:06 +0000
Message-ID: <512828.rc3134375470@nixpkgs.nixlore.dev>
In-Reply-To: <512828.patch.df356804c4b5@nixpkgs.nixlore.dev>
References: <512828@nixpkgs.nixlore.dev> <512828.patch.df356804c4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512828#discussion_r3134375470
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
> @@ -90,28 +105,38 @@ buildPythonPackage (finalAttrs: {
> [...]
>    nativeCheckInputs = [
> -    numpy
>      pytestCheckHook
>    ];
>  
>    enabledTestPaths = [
>      "tests/"
> +    # "tests/test_cufile.py"

```suggestion
```
