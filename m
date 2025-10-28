From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: mark as broken
Date: Tue, 28 Oct 2025 18:28:11 +0000
Message-ID: <455230.rc2470637167@nixpkgs.nixlore.dev>
In-Reply-To: <455230.rc2460503219@nixpkgs.nixlore.dev>
References: <455230@nixpkgs.nixlore.dev> <455230.rc2460503219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455230#discussion_r2470637167
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
> @@ -55,6 +55,7 @@ mkDerivation rec {
>      mainProgram = "kdb3_sqlite3_dump";
>      license = licenses.lgpl2;
>      platforms = platforms.linux;
> +    broken = true;

I was able to build it correctly using the latest commit. Instead of adding even more patches I updated to an unstable version, please take a look and let me know if it's a better alternative to marking as broken: https://github.com/NixOS/nixpkgs/pull/456519
