From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icestorm: 2020.12.04 -> 0-unstable-2025-06-03
Date: Tue, 12 Aug 2025 13:19:11 +0000
Message-ID: <430846.rc2269822184@nixpkgs.nixlore.dev>
In-Reply-To: <430846.patch.bffa59d5bc77@nixpkgs.nixlore.dev>
References: <430846@nixpkgs.nixlore.dev> <430846.patch.bffa59d5bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430846#discussion_r2269822184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestorm/package.nix b/pkgs/by-name/ic/icestorm/package.nix
> @@ -18,48 +19,50 @@
>    usePyPy ? stdenv.hostPlatform.system == "x86_64-linux",
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "icestorm";
> -  version = "2020.12.04";
> +  version = "0-unstable-2025-06-03";

We should keep the last release name instead of 0
