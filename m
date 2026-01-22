From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:40:23 +0000
Message-ID: <470575.rc2715685717@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3690932967@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3690932967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715685717
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm/module.nix b/nixos/modules/services/x11/window-managers/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +          class = "Firefox";
> +          instance = null;
> +          title = null;
> +          tagsMask = 256;
> +          isFloating = false;
> +          monitor = -1;
> +        }
> +      ];

Because of how the config is merged, a user attempting to add something to `rules` would instead override it. Is this how it's meant to work? If not, the defaults should be set in `config` (at least I think, I haven't found any better way to set defaults like this).
