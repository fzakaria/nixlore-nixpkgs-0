From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Tue, 13 Oct 2026 12:47:36 +0000
Message-ID: <568480.rc4258798084@nixpkgs.nixlore.dev>
In-Reply-To: <568480.patch.5d2c4c037843@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev> <568480.patch.5d2c4c037843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480#discussion_r4258798084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-themes-extra/package.nix b/pkgs/by-name/gn/gnome-themes-extra/package.nix
> @@ -6,56 +6,71 @@
> [...]
>  
>    src = fetchurl {
> -    url = "mirror://gnome/sources/gnome-themes-extra/${lib.versions.majorMinor version}/gnome-themes-extra-${version}.tar.xz";
> +    url = "mirror://gnome/sources/gnome-themes-extra/${lib.versions.majorMinor finalAttrs.version}/gnome-themes-extra-${finalAttrs.version}.tar.xz";
>      hash = "sha256-fEugv/AB8G2Jg8/BBa2qxC3x0SZ6JZF5ingLrFV6WBk=";
>    };
>  
>    passthru = {

passthru is normally placed straight before meta
