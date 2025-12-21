From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 21 Dec 2025 15:03:11 +0000
Message-ID: <446307.rc2637879765@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2616386920@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2616386920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2637879765
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -829,133 +832,84 @@ in
> [...]
> +                    d = {
> +                      user = cfg.user;
> +                      group = cfg.group;
> +                      mode = "0750";
> +                    };
> +                  };
> +                })
> +                [

Added :+1:
