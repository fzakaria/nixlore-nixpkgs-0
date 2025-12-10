From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 10 Dec 2025 12:54:50 +0000
Message-ID: <446307.rc2606558290@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2606093442@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2606093442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2606558290
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -524,123 +495,137 @@ in
> [...]
> +                && builtins.hasAttr "credentials_path" cfg.settings.general.api.server.online_client
> +              ;
> +            in
> +            usesHub && onlineApiCredentialsAreSet;
> +          message = "`cfg.settings.general.api.server.online_client.credentials_path` needs to set.";
> +        }
> +      ];
> +

Weird... but thank you for the hint!
