From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: mark as broken
Date: Fri, 24 Oct 2025 19:54:39 +0000
Message-ID: <455230.rc2461832285@nixpkgs.nixlore.dev>
In-Reply-To: <455230.rc2460503219@nixpkgs.nixlore.dev>
References: <455230@nixpkgs.nixlore.dev> <455230.rc2460503219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455230#discussion_r2461832285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
> @@ -55,6 +55,7 @@ mkDerivation rec {
>      mainProgram = "kdb3_sqlite3_dump";
>      license = licenses.lgpl2;
>      platforms = platforms.linux;
> +    broken = true;

https://hydra.nixos.org/build/309847301/nixlog/1

That's the cmake 4 update
