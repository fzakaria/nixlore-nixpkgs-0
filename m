From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Sat, 21 Mar 2026 22:51:08 +0000
Message-ID: <502046.rc2970457230@nixpkgs.nixlore.dev>
In-Reply-To: <502046.patch.5733caf502cf@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev> <502046.patch.5733caf502cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#discussion_r2970457230
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -321,13 +323,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      })
>    ]
> -  ++ lib.optionals (lib.versionAtLeast version "25.8.2.2") [
> -    # Fix build with Poppler 25.10
> -    (fetchpatch2 {
> -      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-fresh/-/raw/f7b0e4385108b95c134599502a7bccf0a41925c8/poppler-25.10.patch";
> -      hash = "sha256-KMsjDtRRH8Vy/FXaVwxUo0Ww10PCE0sK8+ZL0Ja2kJQ=";
> -    })

Won't we still need it when bumping LO Still, or did you check that no?
