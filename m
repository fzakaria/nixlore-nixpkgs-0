From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 08:27:20 +0000
Message-ID: <563106.rc4003411207@nixpkgs.nixlore.dev>
In-Reply-To: <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev> <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106#discussion_r4003411207
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -60,6 +62,8 @@ let
>        mv "$out/opt/todesk/bin" "$out/bin"
>        cp "$out/bin/libmfx.so.1" "$out/lib"
>        cp "$out/bin/libglut.so.3" "$out/lib"
> +      cp "$out/bin/libzulerLog.so" "$out/lib"

New .so in .deb
