From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arena: drop
Date: Sat, 08 Aug 2026 18:48:39 +0000
Message-ID: <550546.rc3741354213@nixpkgs.nixlore.dev>
In-Reply-To: <550546.rc3741323027@nixpkgs.nixlore.dev>
References: <550546@nixpkgs.nixlore.dev> <550546.rc3741323027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550546#discussion_r3741354213
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
> @@ -1,98 +0,0 @@
> [...]
> -
> -in
> -stdenv.mkDerivation rec {
> -  pname = "arena";
> -  version = "3.10-beta";
> -
> -  src = fetchurl {
> -    url = "http://www.playwitharena.de/downloads/arenalinux_64bit_${

True
