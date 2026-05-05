From: "RemuSalminen" <RemuSalminen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator: 2019-04-23 -> 1.3.1
Date: Tue, 05 May 2026 14:10:34 +0000
Message-ID: <513789.rc3189092097@nixpkgs.nixlore.dev>
In-Reply-To: <513789.rc3188347650@nixpkgs.nixlore.dev>
References: <513789@nixpkgs.nixlore.dev> <513789.rc3188347650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513789#discussion_r3189092097
X-GitHub-Login: RemuSalminen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ultrastar-creator/default.nix b/pkgs/tools/misc/ultrastar-creator/default.nix
> @@ -2,64 +2,109 @@
> [...]
>  
> -# TODO: get rid of (unfree) libbass
> -# issue:https://github.com/UltraStar-Deluxe/UltraStar-Creator/issues/3
> -# there’s a WIP branch here:
> -# https://github.com/UltraStar-Deluxe/UltraStar-Creator/commits/BASS_removed
> -
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Thank you :) This was good to know!
