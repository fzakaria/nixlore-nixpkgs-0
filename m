From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libtsm, kmscon}: version bumps
Date: Mon, 29 Dec 2025 14:48:05 +0000
Message-ID: <467831.rc2651134302@nixpkgs.nixlore.dev>
In-Reply-To: <467831.patch.146fc3a5c456@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev> <467831.patch.146fc3a5c456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831#discussion_r2651134302
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -63,10 +68,6 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  patches = [
> -    ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
> -  ];
> -
>    meta = with lib; {

please drop `with lib;` while we are at it
