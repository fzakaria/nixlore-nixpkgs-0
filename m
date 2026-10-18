From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: fix plugin translations
Date: Sun, 18 Oct 2026 12:46:38 +0000
Message-ID: <575513.rc4307068270@nixpkgs.nixlore.dev>
In-Reply-To: <575513.rc4306538507@nixpkgs.nixlore.dev>
References: <575513@nixpkgs.nixlore.dev> <575513.rc4306538507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575513#discussion_r4307068270
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
>    postInstall = lib.optionalString withPlugins ''
>      ln -s ${audacious-plugins}/lib/audacious $out/lib
>      ln -s ${audacious-plugins}/share/audacious/Skins $out/share/audacious/
> +    lndir -silent ${audacious-plugins}/share/locale $out/share/locale

Sounds good. Looks like there are no file conflicts.
https://archlinux.org/packages/extra/x86_64/audacious-plugins/
