From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 10:21:49 +0000
Message-ID: <566754.rc4103597497@nixpkgs.nixlore.dev>
In-Reply-To: <566754.rc4102862008@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.rc4102862008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4103597497
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,266 @@
> [...]
> +        ];
> +      };
> +    };
> +
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      inherit (cfg) group;
> +      home = cfg.environment.GRIST_USER_ROOT;

Hmm let's try, it's easy now that we have a nixos test :)
