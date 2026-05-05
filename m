From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator: 2019-04-23 -> 1.3.1
Date: Tue, 05 May 2026 12:22:30 +0000
Message-ID: <513789.rc3188347650@nixpkgs.nixlore.dev>
In-Reply-To: <513789.patch.cf4caa0ae2bc@nixpkgs.nixlore.dev>
References: <513789@nixpkgs.nixlore.dev> <513789.patch.cf4caa0ae2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513789#discussion_r3188347650
X-GitHub-Login: jackrosenberg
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

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
please use the [finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) :)
