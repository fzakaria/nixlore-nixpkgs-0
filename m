From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 19:09:47 +0000
Message-ID: <470575.rc2702652344@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2702144854@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2702144854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702652344
X-GitHub-Login: maevii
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

I'm not very familiar with `dwm`, is `dmenu_run` included in its package? That's what I was getting at, if it isn't then I don't think it should be made a default like this.
