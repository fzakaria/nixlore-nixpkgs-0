From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:54:28 +0000
Message-ID: <470575.rc2715725102@nixpkgs.nixlore.dev>
In-Reply-To: <470575.patch.bd7c50669a8f@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.patch.bd7c50669a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715725102
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm/file.nix b/nixos/modules/services/x11/window-managers/dwm/file.nix
> @@ -0,0 +1,225 @@
> [...]
> +        concatMapStringsSep ",\n        " (
> +          button: ''{${button.click},${button.mask},${button.button},${button.function},${button.argument}}''
> +        ) cfg.buttons
> +      },
> +  };
> +
> +  ${cfg.file.append}
> +''

Just for the sake of maintainability, the layout of this should probably be based on the [upstream example](https://git.suckless.org/dwm/file/config.def.h.html)
