From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 2.0.6 -> 2.0.8
Date: Sat, 16 May 2026 23:11:27 +0000
Message-ID: <517346.rc3253708421@nixpkgs.nixlore.dev>
In-Reply-To: <517346.patch.54cdb7b1a81d@nixpkgs.nixlore.dev>
References: <517346@nixpkgs.nixlore.dev> <517346.patch.54cdb7b1a81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517346#discussion_r3253708421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -22,23 +23,36 @@
> [...]
>    postPatch = ''
> -    substituteInPlace debian/com.raspberrypi.rpi-imager.desktop \
> -      --replace-fail "/usr/bin/" ""
> -
> -    substituteInPlace src/CMakeLists.txt \
> -      --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
> +        substituteInPlace debian/com.raspberrypi.rpi-imager.desktop \
> +          --replace-fail "/usr/bin/" ""

Note also the sloppy indentation.
