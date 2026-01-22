From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 10:16:05 +0000
Message-ID: <470575.rc2716228874@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2715685717@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2715685717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2716228874
X-GitHub-Login: 20Finger-Squared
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

These rules are meant to be an example in dwm but they are the default example thus I left it as`default` instead of an `example`
