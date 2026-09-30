From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-solarized-gtk-theme: reinit at 20230408
Date: Wed, 30 Sep 2026 12:21:37 +0000
Message-ID: <568405.rc4144491934@nixpkgs.nixlore.dev>
In-Reply-To: <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
References: <568405@nixpkgs.nixlore.dev> <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568405#discussion_r4144491934
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  gdk-pixbuf,
> +  glib,
> +  inkscape,
> +  python3,
> +  sassc,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Suggestion for follow-up: is there any reason not to use `stdenvNoCC` instead?
