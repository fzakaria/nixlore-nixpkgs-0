From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Thu, 12 Feb 2026 15:04:17 +0000
Message-ID: <457906.rc2799406521@nixpkgs.nixlore.dev>
In-Reply-To: <457906.rc2799395846@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev> <457906.rc2799395846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#discussion_r2799406521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -136,7 +125,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      curl
> +    crc32c
>      dht
> +    fast-float
>      fmt
>      libb64

https://github.com/transmission/transmission/commit/02ca4e3e2b219c1552f48eb67eac5dd1a277dce2
