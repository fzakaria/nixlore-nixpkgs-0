From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 20 Dec 2025 23:27:57 +0000
Message-ID: <446307.rc2637434991@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386271286@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386271286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2637434991
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -843,119 +817,144 @@ in
> [...]
> +                  localParsersS00RawDir
> +                  localParsersS01ParseDir
> +                  localParsersS02EnrichDir
> +                  localContextsDir
> +                  notificationsDir
> +                  pluginDir
> +                ]
> +            )

I'm closing this as I've replaced this with `environment.etc`.
