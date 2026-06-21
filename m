From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Sun, 21 Jun 2026 20:51:20 +0000
Message-ID: <524195.rc3449046982@nixpkgs.nixlore.dev>
In-Reply-To: <524195.rc3431678844@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.rc3431678844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3449046982
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    lz4
> +    zlib
> +    zstd
> +    xxhash
> +    gccForLibs
> +  ];
> +
> +  env.HOME = "/build";

@erics118 let me know if this fix worked
