From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 15:52:51 +0000
Message-ID: <595683.rc4787367068@nixpkgs.nixlore.dev>
In-Reply-To: <595683.patch.4c1c35994137@nixpkgs.nixlore.dev>
References: <595683@nixpkgs.nixlore.dev> <595683.patch.4c1c35994137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595683#discussion_r4787367068
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
> @@ -56,26 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>    };
>  
> -  # Fixes removal of 'QTEST_DISABLE_KEYPAD_NAVIGATION' in Qt 6.12.
> -  # Fixed upstream in https://codeberg.org/ChiPass/ChiPass/pulls/247
> -  # Remove on next version bump.
> -  patches = [
> -    ./0001-fix_qt6_keypad_removal.patch

please also remove this patch file from the package dir
