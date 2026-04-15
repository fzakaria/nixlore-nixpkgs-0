From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Wed, 15 Apr 2026 15:26:47 +0000
Message-ID: <493438.rc3087572723@nixpkgs.nixlore.dev>
In-Reply-To: <493438.rc2843571729@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev> <493438.rc2843571729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#discussion_r3087572723
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
> @@ -85,6 +82,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libevdev
> +    lua5_4_compat

Since it lists `>=5.4`, any chance we can build against 5.5? Would be nice to take advantage of the new features, and also avoid any incompatibilities introduced later down the line.
