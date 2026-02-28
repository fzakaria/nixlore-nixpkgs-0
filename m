From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 12:08:10 +0000
Message-ID: <495166.rc2867416023@nixpkgs.nixlore.dev>
In-Reply-To: <495166.r3870402950@nixpkgs.nixlore.dev>
References: <495166@nixpkgs.nixlore.dev> <495166.r3870402950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495166#discussion_r2867416023
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix b/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A port of the Colorful-Dark-Global-6 theme for Plasma";
> +    homepage = "https://github.com/L4ki/Colorful-Plasma-Themes/tree/main/Colorful%20Global%20Themes/Colorful-Dark-Global-6";
> +    license = stdenv.lib.licenses.gpl3;
> +    maintainers = [ stdenv.lib.maintainers.liamthexpl0rer ];
> +    platforms = stdenv.lib.platforms.all;

```suggestion
    license = lib.licenses.gpl3;
    maintainers = [ lib.maintainers.liamthexpl0rer ];
    platforms = lib.platforms.all;
```
