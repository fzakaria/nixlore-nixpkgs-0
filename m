From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 21:57:08 +0000
Message-ID: <437310.rc2305377796@nixpkgs.nixlore.dev>
In-Reply-To: <437310.rc2304296268@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.rc2304296268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2305377796
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +                localParsersS01ParseDir
> +                localParsersS02EnrichDir
> +                localContextsDir
> +                notificationsDir
> +                pluginDir
> +              ]
> +          )
> +          // builtins.listToAttrs (

I see your point but I think that I'm not experienced enough to give a strong opinion about this... but I'd say that using `mkMerge` may be the more intuitive one.
However, I'd wait for another opinion who is more experienced than me :sweat_smile:
