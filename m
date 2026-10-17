From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sat, 17 Oct 2026 22:08:30 +0000
Message-ID: <550395.rc4304711521@nixpkgs.nixlore.dev>
In-Reply-To: <550395.rc4304676356@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.rc4304676356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4304711521
X-GitHub-Login: evanwporter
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

other than this; it looks good. Though maybe add a extraSessionsCommand option? Though I don't know if there's any programs you might want to start up alongside kwm, since the bar is drawn internally.
