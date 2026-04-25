From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 20:58:43 +0000
Message-ID: <480196.rc3142560651@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.e217a25c1baa@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.e217a25c1baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142560651
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -96,5 +95,6 @@ mkDerivationWith python3.pkgs.buildPythonApplication {
>      mainProgram = "openshot-qt";
>      maintainers = [ ];
>      platforms = lib.platforms.unix;
> +    broken = true; # pyqtwebengine has been removed

Can we expect this to be addressed upstream any time soon? Otherwise if it’s unmaintained and will be broken now, should we just drop?
