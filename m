From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 30 Jul 2026 09:00:04 +0000
Message-ID: <498040.rc3681384680@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3681337922@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3681337922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3681384680
X-GitHub-Login: neobrain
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

Haven't rebuilt yet, but seems like `fetchSubmodules = true;` was accidentally added here instead of adding it to the `MSA` dependency?
