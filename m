From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: add warning to check timestamp
Date: Thu, 11 Sep 2025 18:34:37 +0000
Message-ID: <442057.rc2342022693@nixpkgs.nixlore.dev>
In-Reply-To: <442057.rc2341681736@nixpkgs.nixlore.dev>
References: <442057@nixpkgs.nixlore.dev> <442057.rc2341681736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442057#discussion_r2342022693
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation {
>      if stdenv.hostPlatform.isAarch64 then
>        (fetchurl {
>          url = "https://web.archive.org/web/20250826093914/https://download.scdn.co/SpotifyARM64.dmg";

@iedame thanks, good point! I've pushed a new commit adding that comment.
