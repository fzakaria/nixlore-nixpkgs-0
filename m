From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Mon, 12 Jan 2026 19:58:05 +0000
Message-ID: <476936.rc2683718134@nixpkgs.nixlore.dev>
In-Reply-To: <476936.rc2682279628@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev> <476936.rc2682279628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#discussion_r2683718134
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -23,22 +29,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "--enable-shared"
>    ];
>  
> +  doCheck = true;
> +
> +  enableParallelBuilding = true;
> +
> +  __structuredAttrs = true;

strictDeps is already set right below.
