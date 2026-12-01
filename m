From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipu7: update to support "media: i2c: cvs"
Date: Tue, 01 Dec 2026 23:05:36 +0000
Message-ID: <579785.rc4762300496@nixpkgs.nixlore.dev>
In-Reply-To: <579785.patch.4e04f213d503@nixpkgs.nixlore.dev>
References: <579785@nixpkgs.nixlore.dev> <579785.patch.4e04f213d503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579785#discussion_r4762300496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
> @@ -108,5 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
>        lib.maintainers.pseudocc
>      ];
>      platforms = [ "x86_64-linux" ];
> +    broken = ipu7-camera-bins.meta.broken;

This is a dependency of this, so automatically marked broken transitively
