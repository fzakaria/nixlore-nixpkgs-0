From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Mon, 04 May 2026 06:21:56 +0000
Message-ID: <490587.rc3179693857@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3179693857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -619,6 +619,31 @@ in
> [...]
> +        Use `services.home-assistant.config.lovelace.dashboards` and
> +        `services.home-assistant.config.lovelace.resource_mode` instead.
> +
> +        See https://www.home-assistant.io/dashboards/dashboards/ for details.
> +      ''
> +    ];
> +
> +    services.home-assistant.config.lovelace.dashboards =

Why not put this inside `options`?
