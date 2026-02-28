From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.2.74.477.g3be53afe -> 1.2.82.428.g0ac8be2b
Date: Sat, 28 Feb 2026 21:27:53 +0000
Message-ID: <494452.rc2867918018@nixpkgs.nixlore.dev>
In-Reply-To: <494452.patch.29552becf258@nixpkgs.nixlore.dev>
References: <494452@nixpkgs.nixlore.dev> <494452.patch.29552becf258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494452#discussion_r2867918018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
> @@ -20,13 +20,13 @@ stdenv.mkDerivation {
>      # https://web.archive.org/web/*/https://download.scdn.co/Spotify.dmg
>      if stdenv.hostPlatform.isAarch64 then
>        (fetchurl {
> -        url = "https://web.archive.org/web/20251212105149/https://download.scdn.co/SpotifyARM64.dmg";
> -        hash = "sha256-/rrThZOpjzaHPX1raDe5X8PqtJeTI4GDS5sXSfthXTQ=";
> +        url = "https://web.archive.org/save/https://download.scdn.co/SpotifyARM64.dmg";

We should replace save with web again
