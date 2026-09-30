From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Wed, 30 Sep 2026 11:11:16 +0000
Message-ID: <568480.rc4143911044@nixpkgs.nixlore.dev>
In-Reply-To: <568480.patch.5d2c4c037843@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev> <568480.patch.5d2c4c037843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480#discussion_r4143911044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-themes-extra/package.nix b/pkgs/by-name/gn/gnome-themes-extra/package.nix
> @@ -40,18 +39,23 @@ stdenv.mkDerivation rec {
> [...]
>      gdk-pixbuf
>    ];
>    propagatedBuildInputs = [
>      adwaita-icon-theme
>      hicolor-icon-theme
>    ];
>  
> +  # Only the GTK2 engine and the gtk-2.0 themes it gates need GTK2.

```suggestion
```
