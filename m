From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: 3.3.1 -> 3.3.3
Date: Fri, 21 Nov 2025 10:18:09 +0000
Message-ID: <462416.rc2549255905@nixpkgs.nixlore.dev>
In-Reply-To: <462416.patch.9db61ce7dde5@nixpkgs.nixlore.dev>
References: <462416@nixpkgs.nixlore.dev> <462416.patch.9db61ce7dde5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462416#discussion_r2549255905
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtscrcpy/package.nix b/pkgs/by-name/qt/qtscrcpy/package.nix
> @@ -46,9 +46,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace QtScrcpy/QtScrcpyCore/{include/QtScrcpyCoreDef.h,src/device/server/server.h} \
> -      --replace-fail 'serverVersion = "3.3.1"' 'serverVersion = "${scrcpy.version}"'
> -    substituteInPlace QtScrcpy/util/config.cpp \

Right, this logic seems to be gone completely
