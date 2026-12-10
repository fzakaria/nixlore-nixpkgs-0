From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bitwig-studio-beta: init at 6.2 Beta 1
Date: Thu, 10 Dec 2026 22:58:01 +0000
Message-ID: <600436.rc4880537490@nixpkgs.nixlore.dev>
In-Reply-To: <600436.rc4879620471@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev> <600436.rc4879620471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436#discussion_r4880537490
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210225801.AofRYB3I1hS_tkVwvC182pBRlig6U9lV2PJsb0UhQsA@z>

> diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "bitwig-studio-beta";
> +  version = "6.2%20Beta%201";
> +
> +  src = fetchurl {
> +    name = "bitwig-studio-${finalAttrs.version}.deb";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux";

Changing the PR title and rewording the commit to be `bitwig-studio-beta: init at 6.2-beta1` would fit better after implementing this.
