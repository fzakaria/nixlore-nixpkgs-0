From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Tue, 16 Jun 2026 12:03:58 +0000
Message-ID: <509379.rc3420524478@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3418304526@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3418304526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3420524478
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616120358.GujcKsiXStM7t1wvTiSl2eFjSSZdGSGAcBhsWR5doXs@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  libuuid,
> +  libtool,
> +  libxml2,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "v2.4.8.3-10521";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
