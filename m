From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdnav: 6.1.1 -> 7.0.0
Date: Tue, 02 Jun 2026 16:27:00 +0000
Message-ID: <470391.rc3342783881@nixpkgs.nixlore.dev>
In-Reply-To: <470391.patch.b4b21cf15fec@nixpkgs.nixlore.dev>
References: <470391@nixpkgs.nixlore.dev> <470391.patch.b4b21cf15fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470391#discussion_r3342783881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvdnav/default.nix b/pkgs/development/libraries/libdvdnav/default.nix
> @@ -8,11 +8,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libdvdnav";
> -  version = "6.1.1";
> +  version = "7.0.0";
>  
>    src = fetchurl {

Why not `fetchFromGitLab` from https://code.videolan.org/videolan/libdvdnav?
