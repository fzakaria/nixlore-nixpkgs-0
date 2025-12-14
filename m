From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsampler: 0.6.1 -> 1.0.1
Date: Sun, 14 Dec 2025 14:48:47 +0000
Message-ID: <455689.rc2617201187@nixpkgs.nixlore.dev>
In-Reply-To: <455689.patch.5d2efc302b3e@nixpkgs.nixlore.dev>
References: <455689@nixpkgs.nixlore.dev> <455689.patch.5d2efc302b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455689#discussion_r2617201187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsampler/package.nix b/pkgs/by-name/qs/qsampler/package.nix
> @@ -2,47 +2,43 @@
> [...]
> -    libgig
> -    libsForQt5.qtbase
> +    qt6.qtbase
>    ];
>  
> -  preConfigure = "make -f Makefile.svn";
> -
>    enableParallelBuilding = true;

That is automatically set for cmake
