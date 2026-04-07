From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Tue, 07 Apr 2026 10:35:09 +0000
Message-ID: <466312.rc3044418660@nixpkgs.nixlore.dev>
In-Reply-To: <466312.patch.50d1876c2dcc@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev> <466312.patch.50d1876c2dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#discussion_r3044418660
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -74,13 +91,18 @@ in
> [...]
>          Restart = "on-failure";
>        };
>      };
>  
>      networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.settings.port ]; };
>    };
> +
> +  meta.maintainers = with lib.maintainers; [ av-gal ];

Same here, this should be done in a different commit.
