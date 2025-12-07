From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neowall: init at 0.4.2
Date: Sun, 07 Dec 2025 04:43:07 +0000
Message-ID: <468526.rc2595933829@nixpkgs.nixlore.dev>
In-Reply-To: <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
References: <468526@nixpkgs.nixlore.dev> <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468526#discussion_r2595933829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    wayland
> +    mesa
> +    libglvnd
> +    libpng
> +    libjpeg
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```
