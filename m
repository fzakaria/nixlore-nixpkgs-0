From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan: 0.7.0.1 -> 0.7.1
Date: Wed, 31 Dec 2025 06:38:15 +0000
Message-ID: <474538.rc2654892132@nixpkgs.nixlore.dev>
In-Reply-To: <474538.patch.a3eecdbc4a97@nixpkgs.nixlore.dev>
References: <474538@nixpkgs.nixlore.dev> <474538.patch.a3eecdbc4a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474538#discussion_r2654892132
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -164,17 +164,6 @@ stdenv.mkDerivation (finalAttrs: {
>        popd
>      '';
>  
> -  patches = [
> -    # Upstream patch to support ffmpeg 8
> -    (fetchpatch2 {

We could remove `fetchpatch2` from inputs since it's no longer used.
