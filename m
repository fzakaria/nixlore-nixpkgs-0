From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Tue, 17 Feb 2026 20:02:26 +0000
Message-ID: <471684.rc2818830800@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2814480954@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2814480954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2818830800
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,127 @@
> [...]
> +        };
> +        port = lib.mkOption {
> +          default = 4568;
> +          description = "Websurfx Redis port";
> +          type = lib.types.port;
> +        };
> +      };
> +      settings = lib.mkOption {

Hey, I've included your commit with a few changes (some formatting and without the redis part).
I'd like to keep this as a seperate commit to be able to see the original ideas like the redis implementation.

It would be awesome if we could import the settings directly from the package (`${cfg.package}/etc/xdg/websurfx/config.lua`) without the need to manually define default values in `config.services.websurfx.settings`. Can you help me with this?

Have a great day!
