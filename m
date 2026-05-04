From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Mon, 04 May 2026 17:25:42 +0000
Message-ID: <490587.rc3183269603@nixpkgs.nixlore.dev>
In-Reply-To: <490587.rc3179701771@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.rc3179701771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3183269603
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -428,21 +430,29 @@ in
> [...]
> +                description = ''
> +                  Lovelace dashboard definitions. When {option}`lovelaceConfig` or
> +                  {option}`lovelaceConfigFile` is set, a YAML-mode dashboard named
> +                  `nixos-lovelace` is added by default.
> +
> +                  See <https://www.home-assistant.io/lovelace/dashboards/> for details.
> +                '';
> +              };

Done. Applied with `defaultText` so the manual renders the conditional.
