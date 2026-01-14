From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Wed, 14 Jan 2026 23:29:11 +0000
Message-ID: <480196.rc2692425786@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.448531580f87@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.448531580f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r2692425786
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -326,14 +314,6 @@ let
>        qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix { };
>        qtwayland = callPackage ../modules/qtwayland.nix { };
>        qtwebchannel = callPackage ../modules/qtwebchannel.nix { };
> -      qtwebengine = callPackage ../modules/qtwebengine.nix {

Needs an alias.
