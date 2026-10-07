From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Wed, 07 Oct 2026 15:27:31 +0000
Message-ID: <571272.rc4208716127@nixpkgs.nixlore.dev>
In-Reply-To: <571272.patch.29f0d0a08826@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.patch.29f0d0a08826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4208716127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
> @@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "libvips";
>      repo = "libvips";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-x6rreWXZC4DunrDwMTXupIQOcCV73QKKL2e3ER4K610=";
> +    hash = "sha256-6fTHAWHcOt0qhZO6xN2CEKO/5W3MEekc6rlbWUyZbeM=";

I am surprised that this does not trigger a mass rebuild, so sure why not
