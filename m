From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sat, 27 Jun 2026 17:09:41 +0000
Message-ID: <535735.rc3486443340@nixpkgs.nixlore.dev>
In-Reply-To: <535735.patch.29607508b9c3@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.patch.29607508b9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3486443340
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  # fails 8 out of 24 tests, problems when loading libc.so.6

If this is no longer the case after the bump, please `doCheck = true`. (However, I could also be convinced this was just Claude being dumb.)
