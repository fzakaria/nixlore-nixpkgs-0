From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: drop obsolete Dolphin FHS dependencies
Date: Thu, 26 Nov 2026 19:50:31 +0000
Message-ID: <592469.rc4712827480@nixpkgs.nixlore.dev>
In-Reply-To: <592469.rc4707707156@nixpkgs.nixlore.dev>
References: <592469@nixpkgs.nixlore.dev> <592469.rc4707707156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592469#discussion_r4712827480
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
> @@ -96,24 +96,6 @@ buildFHSEnv {
> [...]
> -      mbedtls
> -      lzo
> -      sfml
> -      gsm
> -      wavpack
> -      orc
> -      nettle
> -      gmp

Agreed, snes9x is already broken and I doubt it is the only one. ffmpeg_6 is a safe removal.
