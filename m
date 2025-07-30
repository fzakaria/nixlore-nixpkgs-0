From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Wed, 30 Jul 2025 06:45:09 +0000
Message-ID: <429347.rc2241688852@nixpkgs.nixlore.dev>
In-Reply-To: <429347.rc2239869483@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev> <429347.rc2239869483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#discussion_r2241688852
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesium-image-compressor/package.nix b/pkgs/by-name/ca/caesium-image-compressor/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    libcaesium
> +    qt6.qtbase
> +    qt6.qtsvg
> +    qt6.qttools
> +  ];
> +

I will add an update script for the next release, given the next release of libcaesium will need manual intervention to change cargoLock and replace it with cargoHash.
