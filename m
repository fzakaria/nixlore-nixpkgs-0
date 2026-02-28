From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 12:06:25 +0000
Message-ID: <495166.rc2867414689@nixpkgs.nixlore.dev>
In-Reply-To: <495166.r3870402950@nixpkgs.nixlore.dev>
References: <495166@nixpkgs.nixlore.dev> <495166.r3870402950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495166#discussion_r2867414689
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix b/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp -r "Colorful Konsole Color Schemes"/* "$out/share/konsole"
> +
> +    cp -r "Colorful Color Schemes"/* "$out/share/color-schemes/"
> +    cp -r "Colorful Icons Themes/Colorful-Dark-Icons" "$out/share/icons/"
> +  '';
> +
> +  meta = {
> +    description = "A port of the Colorful-Dark-Global-6 theme for Plasma";

```suggestion
    description = "Port of the Colorful-Dark-Global-6 theme for Plasma";
```
