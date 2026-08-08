From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arena: drop
Date: Sat, 08 Aug 2026 18:35:03 +0000
Message-ID: <550546.rc3741323027@nixpkgs.nixlore.dev>
In-Reply-To: <550546.patch.84a8896bed64@nixpkgs.nixlore.dev>
References: <550546@nixpkgs.nixlore.dev> <550546.patch.84a8896bed64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550546#discussion_r3741323027
X-GitHub-Login: whispersofthedawn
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

http only in 2026. horrifying.
