From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Tue, 24 Feb 2026 12:58:09 +0000
Message-ID: <493438.rc2846977695@nixpkgs.nixlore.dev>
In-Reply-To: <493438.rc2843571729@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev> <493438.rc2843571729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#discussion_r2846977695
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
> @@ -85,6 +82,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libevdev
> +    lua5_4_compat

No, you are right. There is no specific reason, as `meson.build` explicitly specifies `lua >= 5.4`, so I will change this. Any tips on if I should change anything about the the lua plugin load directory? Maybe in the nixos Module?

Anyway, thanks for the fast and thorough review!
