From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 20:51:09 +0000
Message-ID: <495221.rc2867876566@nixpkgs.nixlore.dev>
In-Reply-To: <495221.patch.429d6cb7f2de@nixpkgs.nixlore.dev>
References: <495221@nixpkgs.nixlore.dev> <495221.patch.429d6cb7f2de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495221#discussion_r2867876566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorfuldarkglobal6-kde/package.nix b/pkgs/by-name/co/colorfuldarkglobal6-kde/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cp -r "Colorful Window Decorations/Colorful-Blur-Dark-Aurorae-6" "$out/share/aurorae/themes/"
> +    cp -r "Colorful Window Decorations/Colorful-Dark-Aurorae-6" "$out/share/aurorae/themes/"
> +    cp -r "Colorful Window Decorations/Colorful-Dark-Color-Aurorae-6" "$out/share/aurorae/themes/"
> +
> +    cp -r "Colorful Konsole Color Schemes"/* "$out/share/konsole"
> +
> +    cp -r "Colorful Color Schemes"/* "$out/share/color-schemes/"
> +    cp -r "Colorful Icons Themes/Colorful-Dark-Icons" "$out/share/icons/"

I would recommend to use install with -t/-d
