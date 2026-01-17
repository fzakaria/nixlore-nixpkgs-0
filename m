From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Sat, 17 Jan 2026 14:28:47 +0000
Message-ID: <471684.rc2701184012@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2698696701@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2698696701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2701184012
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,120 @@
> [...]
> +        };
> +        port = lib.mkOption {
> +          default = 4568;
> +          description = "Websurfx Redis port";
> +          type = lib.types.port;
> +        };
> +      };
> +      settings = lib.mkOption {

The whole config can already be changed via `services.websurfx.settings` like `services.websurfx.settings.port = 1234`.
Adding an option to every value just increases maintanence work.
The options are already documented in the settings description and port+binding_ip are shown as an default example.
