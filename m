From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 18:14:52 +0000
Message-ID: <470575.rc2702615141@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2702145942@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2702145942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702615141
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +        description = "1 means respect size hints in tiled resizals";
> +      };
> +      lockfullscreen = mkOption {
> +        type = types.bool;
> +        default = true;
> +        example = false;
> +        description = "1 will force focus on the fullscreen window";
> +      };

mkEnableOption defaults to false and as I wanted to keep dwm default options as the defaults for the module I did it like this.
