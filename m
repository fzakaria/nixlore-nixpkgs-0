From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: mark as broken
Date: Fri, 24 Oct 2025 13:40:54 +0000
Message-ID: <455230.rc2460535332@nixpkgs.nixlore.dev>
In-Reply-To: <455230.rc2460503219@nixpkgs.nixlore.dev>
References: <455230@nixpkgs.nixlore.dev> <455230.rc2460503219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455230#discussion_r2460535332
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
> @@ -55,6 +55,7 @@ mkDerivation rec {
>      mainProgram = "kdb3_sqlite3_dump";
>      license = licenses.lgpl2;
>      platforms = platforms.linux;
> +    broken = true;

@SuperSandro2000 what should the comment say? I don't actually know what specifically about #380680 broke this package.
