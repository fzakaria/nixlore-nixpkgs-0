From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Mon, 29 Sep 2025 01:34:44 +0000
Message-ID: <446904.rc2386496673@nixpkgs.nixlore.dev>
In-Reply-To: <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev> <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#discussion_r2386496673
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/35/42/b1a708bb8b21d7a68ae7394287db440974b68a0e/tmx-cups-src-ImpactReceipt-${version}_pck_e.zip";
> +    sha256 = "sha256-c6VpnNXYebkDkK9kcTZ/ILE8pD/qSWKCHYqkHV+WIkc=";
> +  };
> +
> +  buildInputs = [ cups ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  unpackPhase = ''

add pre/postUnpack
