From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 30 Jul 2026 08:53:52 +0000
Message-ID: <498040.rc3681337922@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3681337922
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -152,8 +177,9 @@ let
>        name = "FlashMLA-source";
>        owner = "vllm-project";
>        repo = "FlashMLA";
> -      rev = "c2afa9cb93e674d5a9120a170a6da57b89267208";
> -      hash = "sha256-pKlwxV6G9iHag/jbu3bAyvYvnu5TbrQwUMFV0AlGC3s=";
> +      rev = "a6ec2ba7bd0a7dff98b3f4d3e6b52b159c48d78b";
> +      hash = "sha256-Oj37H0swZdxaprpaHq0XfOCagc0ypYKpS8e6JzqcDQg=";

It seems the hash is wrong for FlashMLA:

```
error: hash mismatch in fixed-output derivation '/nix/store/88fl2g32djb7xhjrpi8f9ahryqaffhzx-FlashMLA-source.drv':
         specified: sha256-Oj37H0swZdxaprpaHq0XfOCagc0ypYKpS8e6JzqcDQg=
            got:    sha256-ALQ35y0Nq454hW+c1EaxE5PoLKrwTxUHDXociG63KWE=
error: Cannot build '/nix/store/lfc7hk4kjv5l5rxal0kq817b6w2b836c-flashmla-1.0.0.drv'.
```
