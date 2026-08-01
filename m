From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magnetic-catppuccin-gtk: bring back package at 1.0.1
Date: Sat, 01 Aug 2026 19:50:55 +0000
Message-ID: <547916.rc3696492986@nixpkgs.nixlore.dev>
In-Reply-To: <547916.patch.f443c19ffe48@nixpkgs.nixlore.dev>
References: <547916@nixpkgs.nixlore.dev> <547916.patch.f443c19ffe48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547916#discussion_r3696492986
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  jdupes,
> +  nix-update-script,
> +  sassc,
> +  accent ? [ "default" ],
> +  shade ? "dark",
> +  size ? "standard",
> +  tweaks ? [ ],
> +}:

Upstream added a new `--shell` option, which we should probably support setting:
```
--shell                 Specify versions for GNOME Shell tweaks:
                         1. float         Floating GNOME Shell panel style
                         2. opacity       Set panel and dock opacity (0.0 to 1.0)
                         3. radius        Set custom border radius (0 to 32)
                         4. no-border     Remove panel and dock border (for float)
```
