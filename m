From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prmers: init at 4.15.35-alpha
Date: Wed, 26 Nov 2025 01:04:40 +0000
Message-ID: <464328.rc2562273429@nixpkgs.nixlore.dev>
In-Reply-To: <464328.patch.41f8e4e78d3d@nixpkgs.nixlore.dev>
References: <464328@nixpkgs.nixlore.dev> <464328.patch.41f8e4e78d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464328#discussion_r2562273429
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prmers/package.nix b/pkgs/by-name/pr/prmers/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    ocl-icd
> +    gmp
> +    curl
> +    python3
> +    libgnurl
> +  ];
> +
> +  installPhase = ''

Why not use the upstream build target: https://github.com/cherubrock-seb/PrMers/blob/fbd35036d01d5a9b1495a774edc04e8677a4a253/Makefile#L62?
