From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Sun, 31 May 2026 14:39:25 +0000
Message-ID: <519655.rc3330372950@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3330372950
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -26,12 +68,6 @@ in
>          description = "Open ports in the firewall for the bazarr web interface.";
>        };
>  
> -      listenPort = lib.mkOption {
> -        type = lib.types.port;
> -        default = 6767;
> -        description = "Port on which the bazarr web interface should listen";
> -      };

Could you define `settings.general.port` so you don't need `cfg.settings.general.port or 6767`. This also makes it clearer what option is needed to set the port without needing to read the docs or look at the module.
