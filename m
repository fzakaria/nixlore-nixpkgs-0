From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages: update hugging-face ecosystem
Date: Mon, 02 Nov 2026 00:06:14 +0000
Message-ID: <568954.rc4437928819@nixpkgs.nixlore.dev>
In-Reply-To: <568954.patch.bd6abd9c0309@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev> <568954.patch.bd6abd9c0309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954#discussion_r4437928819
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
> @@ -43,24 +40,21 @@
> [...]
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "diffusers";
> -  version = "0.38.0";
> +  version = "0.42.1";
>    pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```
