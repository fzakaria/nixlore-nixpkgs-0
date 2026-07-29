From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-gc: fix version
Date: Wed, 29 Jul 2026 11:36:06 +0000
Message-ID: <546926.rc3673799199@nixpkgs.nixlore.dev>
In-Reply-To: <546926.rc3673794326@nixpkgs.nixlore.dev>
References: <546926@nixpkgs.nixlore.dev> <546926.rc3673794326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546926#discussion_r3673799199
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/gc.nix b/pkgs/applications/virtualization/docker/gc.nix
> @@ -12,7 +12,7 @@
>  }:
>  stdenv.mkDerivation {
>    pname = "docker-gc";
> -  version = "unstable-2015-10-5";
> +  version = "0-unstable-2015-10-5";

zero padded + correct the version (see https://github.com/spotify/docker-gc/commit/b0cc52aa3da2e2ac0080794e0be6e674b1f063fc)
