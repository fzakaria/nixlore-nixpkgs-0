From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdash: init at 0-unstable-2023-06-24
Date: Tue, 22 Jul 2025 19:43:21 +0000
Message-ID: <427542.rc2223681815@nixpkgs.nixlore.dev>
In-Reply-To: <427542.rc2223673933@nixpkgs.nixlore.dev>
References: <427542@nixpkgs.nixlore.dev> <427542.rc2223673933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427542#discussion_r2223681815
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdash/package.nix b/pkgs/by-name/gd/gdash/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    SDL2_image
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = " -I${SDL2_image}/include/SDL2";
> +
> +  doCheck = true;
> +
> +  checkPhase = "make check";

I just do `checkTarget = "check";` correct?
