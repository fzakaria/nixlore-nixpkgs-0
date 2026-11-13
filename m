From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thermald: follow upstream as much as possible
Date: Fri, 13 Nov 2026 12:22:38 +0000
Message-ID: <587565.rc4563190159@nixpkgs.nixlore.dev>
In-Reply-To: <587565.rc4562895302@nixpkgs.nixlore.dev>
References: <587565@nixpkgs.nixlore.dev> <587565.rc4562895302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587565#discussion_r4563190159
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -61,6 +61,8 @@ in
>              ${if cfg.configFile != null then "--config-file ${cfg.configFile}" else "--adaptive"} \
>              --dbus-enable
>          '';
> +        Restart = "on-failure";
> +        RestartSec = "5s";
>        };
>      };

Agreed Thanks!
