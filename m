From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 08:44:04 +0000
Message-ID: <577231.rc4346279567@nixpkgs.nixlore.dev>
In-Reply-To: <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4346279567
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

This app was broken and wasn't built because lazarus for darwin was unavailable. I've checked this app - it works:

https://github.com/user-attachments/assets/53b2f107-9eae-4dfe-a818-2ed7bc6e4f12
