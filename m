From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages: update hugging-face ecosystem
Date: Mon, 02 Nov 2026 00:06:08 +0000
Message-ID: <568954.rc4437928546@nixpkgs.nixlore.dev>
In-Reply-To: <568954.patch.a3b6c37f17a1@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev> <568954.patch.a3b6c37f17a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954#discussion_r4437928546
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
> @@ -9,27 +9,26 @@
> [...]
>    xxhash,
>  }:
>  buildPythonPackage (finalAttrs: {
>    pname = "datasets";
> -  version = "4.5.0";
> +  version = "5.1.0";
>    pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```
https://github.com/NixOS/nixpkgs/pull/543976
