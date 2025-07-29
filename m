From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Tue, 29 Jul 2025 15:56:12 +0000
Message-ID: <429347.rc2240296719@nixpkgs.nixlore.dev>
In-Reply-To: <429347.rc2239869483@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev> <429347.rc2239869483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#discussion_r2240296719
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

I may need to make a joint update script, because https://github.com/Lymphatus/caesium-image-compressor/blob/main/libcaesium.conf requires a specific version of libcaesium.

Not sure how well it bodes with r-ryantm infra
