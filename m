From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: 4.20.3 -> 4.22.1
Date: Sat, 11 Apr 2026 15:55:18 +0000
Message-ID: <509010.rc3068239317@nixpkgs.nixlore.dev>
In-Reply-To: <509010.patch.38e8277a270c@nixpkgs.nixlore.dev>
References: <509010@nixpkgs.nixlore.dev> <509010.patch.38e8277a270c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509010#discussion_r3068239317
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
> @@ -93,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-KHPykDCIpmxxFz6i7YX/riZqZrlyw6SEK7svbxh+wVM=";
> +    hash = "sha256-zXtanEESfab7MhxahCrXPGLmmW+c4/GWDKUJ9lWdVfw=";
>    };
>  
>    # TODO: make it unconditional on rebuild, drop on version >= 4.20.4

someone didn't read this comment
