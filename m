From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 05 Jan 2026 21:44:05 +0000
Message-ID: <446307.rc2662889620@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2662144487@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2662144487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2662889620
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -5,26 +5,55 @@
> [...]
> +        "settings"
> +        "general"
> +        "api"
> +        "client"
> +        "credentials_path"
> +      ]
> +      (config: config.services.crowdsec.settings.lapi.credentialsFile)
> +    )

@gaelj what is your email? I'd like to add you to the `Co-authored` list.
