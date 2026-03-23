From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Mon, 23 Mar 2026 08:18:41 +0000
Message-ID: <502466.rc2973512706@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2973512706
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    "-DLOVR_USE_STEAM_AUDIO=OFF"
> +    "-DLOVR_USE_OCULUS_AUDIO=OFF"
> +    "-DFETCHCONTENT_SOURCE_DIR_JOLTPHYSICS=${joltphysics-src}"
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''

Seems like it would work more as an installCheckPhase on the post installed bins
