From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nemo-relay: init at 0.7.3
Date: Sun, 16 Aug 2026 14:05:07 +0000
Message-ID: <553322.rc3791926486@nixpkgs.nixlore.dev>
In-Reply-To: <553322.rc3791916538@nixpkgs.nixlore.dev>
References: <553322@nixpkgs.nixlore.dev> <553322.rc3791916538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553322#discussion_r3791926486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    ]
> +    ++ finalAttrs.passthru.optional-dependencies.langgraph;
> +    langchain-nvidia = [
> +      # langchain-nvidia-ai-endpoints # not packaged
> +      aiohttp
> +    ]
> +    ++ finalAttrs.passthru.optional-dependencies.langchain;
> +  };

see https://github.com/NVIDIA/NeMo-Relay/tree/main/python/nemo_relay#package-surface
