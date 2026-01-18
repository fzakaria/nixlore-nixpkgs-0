From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 19:21:35 +0000
Message-ID: <470575.rc2702659885@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2702144854@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2702144854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702659885
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +      };
> +      launchKey = mkOption {
> +        type = types.str;
> +        default = "XK_p";
> +      };
> +      appCmd = mkOption {
> +        type = types.str;
> +        default = "dmenu_run";

dmenu_run is included as `dmenu_run` uses the path to find all binaries and runs the one you chose `dmenu` takes inputs and lets you chose which input to chose typically used for shell script.
Sorry reread your message no dwm doesn't include dmenu but it does have it as the default and as I am trying to keep all dwm defaults as the defaults inside the module.
However st and dmenu are a part of the suckless software which is why I chose to keep it, but yes with you saying this i will turn it into an example instead of a default.
