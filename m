From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Sun, 25 Jan 2026 22:53:46 +0000
Message-ID: <471684.rc2725995960@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2698677679@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2698677679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2725995960
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,120 @@
> [...]
> +              redis_url = "redis://127.0.0.1:${toString cfg.redis.port}";
> +            }
> +            // cfg.settings
> +          )
> +        }' > ".config/websurfx/config.lua"
> +      '';
> +      script = lib.getExe cfg.package;
> +      serviceConfig = {

Oh, I didn't kw this. Thank you for the explanation! I've included your suggestion now.
