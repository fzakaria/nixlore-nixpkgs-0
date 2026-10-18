From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 07:35:07 +0000
Message-ID: <550395.rc4306193860@nixpkgs.nixlore.dev>
In-Reply-To: <550395.rc4304676356@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.rc4304676356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4306193860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/kwm.nix b/nixos/modules/programs/wayland/kwm.nix
> @@ -0,0 +1,51 @@
> [...]
> +        with pkgs; [ alacritty wmenu kanshi ]
> +      '';
> +
> +      description = ''
> +        Extra packages to be installed system wide.  See [useful
> +        software suggested by
> +        river](https://codeberg.org/river/wiki/src/branch/main/pages/useful-software.md)
> +        for a list of useful software.

Thanks, fixed. I'll leave out `extraSessionCommands` for now: kwm has its own autostart setting, and river's init file can start anything else, so it would mostly duplicate those.
