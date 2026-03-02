From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Mon, 02 Mar 2026 21:38:50 +0000
Message-ID: <472655.rc2874789618@nixpkgs.nixlore.dev>
In-Reply-To: <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2874789618
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -502,25 +551,15 @@ stdenv.mkDerivation (
> [...]
> -        "bin/syncqt.pl"
> -        "bin/uic"
> -      ];
> -
>        postFixup = ''
>          # Don't retain build-time dependencies like gdb.
>          sed '/QMAKE_DEFAULT_.*DIRS/ d' -i $dev/mkspecs/qconfig.pri
> +

Another unrelated change.
