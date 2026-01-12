From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 12 Jan 2026 02:08:56 +0000
Message-ID: <446307.rc2680681854@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2680380098@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2680380098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2680681854
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,419 @@ in
> [...]
> +
> +          message = "`config.services.crowdsec.settings.general.api.server.online_client.credentials_path` needs to set.";
> +        }
> +      ];
> +
> +      services.crowdsec.settings.general = rec {
>          common = {
>            daemonize = false;

Can you remove this in your PR?
