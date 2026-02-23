From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowemu: 1.2.0 -> 1.3.0
Date: Mon, 23 Feb 2026 22:57:10 +0000
Message-ID: <483839.rc2843497591@nixpkgs.nixlore.dev>
In-Reply-To: <483839.patch.95b90bae280b@nixpkgs.nixlore.dev>
References: <483839@nixpkgs.nixlore.dev> <483839.patch.95b90bae280b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483839#discussion_r2843497591
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
> @@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    postInstall = ''
>      mv $out/bin/snow_frontend_egui $out/bin/snowemu
>  
> -    install -Dm644 docs/images/snow_icon.png $out/share/icons/hicolor/apps/snowemu.png
> +    install -Dm644 assets/snow_icon.png $out/share/icons/hicolor/apps/snowemu.png

See https://specifications.freedesktop.org/icon-theme/latest/#directory_layout
```suggestion
    install -Dm644 assets/snow_icon.png $out/share/icons/hicolor/1024x1024/apps/snowemu.png
```
