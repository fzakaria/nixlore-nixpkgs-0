From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t4kcommon: fix build with cmake4
Date: Sat, 25 Oct 2025 16:05:18 +0000
Message-ID: <455425.rc2462924932@nixpkgs.nixlore.dev>
In-Reply-To: <455425.rc2462916742@nixpkgs.nixlore.dev>
References: <455425@nixpkgs.nixlore.dev> <455425.rc2462916742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455425#discussion_r2462924932
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t4/t4kcommon/package.nix b/pkgs/by-name/t4/t4kcommon/package.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>        url = "https://salsa.debian.org/tux4kids-pkg-team/t4kcommon/raw/f7073fa384f5a725139f54844e59b57338b69dc7/debian/patches/libpng16.patch";
>        hash = "sha256-auQ8VvOyvLE1PD2dfeHZJV+MzIt1OtUa7OcOqsXTAYI=";
>      })
> +    ./linebreak-fix.patch

Done, thank you!
