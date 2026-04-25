From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 21:08:26 +0000
Message-ID: <480196.rc3142571140@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.448531580f87@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.448531580f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142571140
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -189,18 +189,6 @@ let
> [...]
> -      # Backport of: https://code.qt.io/cgit/qt/qtwebengine-chromium.git/commit/?id=a766045f65f934df3b5f1aa63bc86fbb3e003a09
> -      ./qtwebengine-ninja-1.12.patch
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      ./qtwebengine-darwin-no-platform-check.patch
> -      ./qtwebengine-mac-dont-set-dsymutil-path.patch
> -      ./qtwebengine-darwin-checks.patch
> -    ];

These patch files need deleting.
