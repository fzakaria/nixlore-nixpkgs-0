From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 12:08:55 +0000
Message-ID: <465019.rc2564742304@nixpkgs.nixlore.dev>
In-Reply-To: <465019.patch.55ff08b517d1@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev> <465019.patch.55ff08b517d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#discussion_r2564742304
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix b/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +{ version, src, ... }:
> +
> +let
> +  mimalloc = fetchurl {
> +    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v${miMallocVersion}.tar.gz";
> +    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";

Different versions have same hash???
