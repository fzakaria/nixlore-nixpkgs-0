From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywal16: fix missing dependency; allow build with backends
Date: Tue, 16 Dec 2025 07:18:54 +0000
Message-ID: <470945.rc2622093127@nixpkgs.nixlore.dev>
In-Reply-To: <470945.patch.512a6f652c98@nixpkgs.nixlore.dev>
References: <470945@nixpkgs.nixlore.dev> <470945.patch.512a6f652c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470945#discussion_r2622093127
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fast-colorthief/default.nix b/pkgs/development/python-modules/fast-colorthief/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pillow
> +    numpy
> +  ];
> +
> +  preBuild = ''
> +    make -j $NIX_BUILD_CORES
> +    cd ..
> +  '';

This part merits some explanation.
