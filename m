From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sun, 26 Apr 2026 13:25:01 +0000
Message-ID: <480196.rc3143541722@nixpkgs.nixlore.dev>
In-Reply-To: <480196.rc3142560651@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.rc3142560651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3143541722
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -96,5 +95,6 @@ mkDerivationWith python3.pkgs.buildPythonApplication {
>      mainProgram = "openshot-qt";
>      maintainers = [ ];
>      platforms = lib.platforms.unix;
> +    broken = true; # pyqtwebengine has been removed

https://github.com/OpenShot/openshot-qt/blob/930ff919762570eaf35a879574da8f8da9f196be/doc/developers.rst#configuring-your-development-environment

At least development docs mention pyside6 as an option. This is likely a case of just needing the package recipe changed. I don't quite remember why i just put broken=true here though
