From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sun, 10 May 2026 02:19:59 +0000
Message-ID: <487681.rc3214193544@nixpkgs.nixlore.dev>
In-Reply-To: <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r3214193544
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
> @@ -0,0 +1,336 @@
> [...]
> +            "leantime.*" = "ALL PRIVILEGES";
> +          };
> +        }
> +      ];
> +      ensureDatabases = [ "leantime" ];
> +    };
> +
> +    services.caddy = mkIf (cfg.caddyVirtualHost != null) {

Any specific reason for using Caddy? Was wondering because the docs states it uses Nginx or Apache
