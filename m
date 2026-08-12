From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 00:44:23 +0000
Message-ID: <549947.rc3762793704@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752011541@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752011541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762793704
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +        (toString modelCfg.model)
> +        "-c"
> +        (toString modelCfg.ctxSize)
> +        "-ngl"
> +        (toString modelCfg.gpuLayers)
> +        "--threads"
> +        (toString modelCfg.threads)
> +        "--no-webui"

True.

Didn't know llama-swap doesn't complain if you pass a llama-cpp with webui. This would coincidentally let you run the ik-llama-cpp fork as it uses old arguments and doesn't accept --no-webui.
