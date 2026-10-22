From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:14:50 +0000
Message-ID: <577194.rc4345526026@nixpkgs.nixlore.dev>
In-Reply-To: <577194@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345526026
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -85,8 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
>    + lib.optionalString stdenv.hostPlatform.isDarwin ''
>      make macos-app
>      mkdir -p "$out/Applications" "$out/bin"
> -    cp -R UltraStarDeluxe.app "$out/Applications/"
> -    ln -s "$out/Applications/UltraStarDeluxe.app/Contents/MacOS/ultrastardx" \
> +    cp -R "UltraStar Deluxe.app" "$out/Applications/"
> +    ln -s "$out/Applications/UltraStar Deluxe.app/Contents/MacOS/ultrastardx" \

This app was broken and wasn't built because lazarus for darwin was unavailable. I've checked this app - it works

https://github.com/user-attachments/assets/593103be-7167-4516-9fe0-66cbfcd701ee
