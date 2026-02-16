From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-directory-studio: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 06:06:39 +0000
Message-ID: <490866.rc2810815962@nixpkgs.nixlore.dev>
In-Reply-To: <490866.patch.4467a2111e59@nixpkgs.nixlore.dev>
References: <490866@nixpkgs.nixlore.dev> <490866.patch.4467a2111e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490866#discussion_r2810815962
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-directory-studio/package.nix b/pkgs/by-name/ap/apache-directory-studio/package.nix
> @@ -70,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
>            ]
>          } \
>          --run "mkdir -p /tmp/SWT-GDBusServer"
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    magick icon.xpm $out/share/icons/hicolor/48x48/apps/apache-directory-studio.png
>      install -D icon.xpm "$out/share/pixmaps/apache-directory-studio.xpm"

Remove this install line then?
