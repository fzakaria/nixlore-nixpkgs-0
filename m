From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Mon, 04 May 2026 17:25:23 +0000
Message-ID: <490587.rc3183267775@nixpkgs.nixlore.dev>
In-Reply-To: <490587.rc3179693857@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.rc3179693857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3183267775
X-GitHub-Login: JamieMagee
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

Moved into `options.lovelace.dashboards.nixos-lovelace`. The deprecation warning for `lovelace.mode` stays in `config` since it's a runtime check on user input.
