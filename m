From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 2025.924.154138 -> 2026.417.201619
Date: Mon, 18 May 2026 03:19:00 +0000
Message-ID: <511274.rc3256130622@nixpkgs.nixlore.dev>
In-Reply-To: <511274.patch.6006d0ced412@nixpkgs.nixlore.dev>
References: <511274@nixpkgs.nixlore.dev> <511274.patch.6006d0ced412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511274#discussion_r3256130622
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -60,24 +63,35 @@
> [...]
> +      pip
> +      setuptools
> +    ]
> +  );
> +  ffmpegPrepared = fetchzip {
> +    url = "https://github.com/LizardByte/build-deps/releases/download/v2026.221.143859/Linux-x86_64-ffmpeg.tar.gz";
> +    hash = "sha256-NGKZ0EFqsa3+/M8vawqFTOuomZXm3SDYYyhvdvdY69Q=";
> +  };

Need to set `meta.sourceProvenance` appropriately due to this.

This also only works for x86_64-linux, needs mapping for all other platforms.
