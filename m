From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: add reload triggers
Date: Sat, 07 Nov 2026 18:59:06 +0000
Message-ID: <584510.rc4503316467@nixpkgs.nixlore.dev>
In-Reply-To: <584510.rc4502442769@nixpkgs.nixlore.dev>
References: <584510@nixpkgs.nixlore.dev> <584510.rc4502442769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584510#discussion_r4503316467
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -881,6 +881,15 @@ in
>                  "crowdsec-setup.service"
>                ];
>  
> +              reloadTriggers = [
> +                cfg.extraGroups
> +                cfg.name
> +                cfg.readOnlyPaths
> +

hm... fair point https://public-files.tornaxo7.de/emojis/thonk.png One second, I'll add them
