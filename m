From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-solarized-gtk-theme: reinit at 20230408
Date: Wed, 30 Sep 2026 12:22:17 +0000
Message-ID: <568405.rc4144496890@nixpkgs.nixlore.dev>
In-Reply-To: <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
References: <568405@nixpkgs.nixlore.dev> <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568405#discussion_r4144496890
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      This is a fork of the Numix GTK theme that replaces the colors of the theme
> +      and icons to use the solarized theme with a solarized green accent color.
> +      This theme supports both the dark and light theme, just as Numix proper.
> +    '';
> +    homepage = "https://github.com/Ferdi265/numix-solarized-gtk-theme";
> +    downloadPage = "https://github.com/Ferdi265/numix-solarized-gtk-theme/releases";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;

Suggestion for follow-up

```suggestion
    platforms = lib.platforms.all;
```
