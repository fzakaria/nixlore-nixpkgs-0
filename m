From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix-db: init at 2.0.5
Date: Thu, 06 Nov 2025 15:17:17 +0000
Message-ID: <459144.rc2499396355@nixpkgs.nixlore.dev>
In-Reply-To: <459144.rc2499063759@nixpkgs.nixlore.dev>
References: <459144@nixpkgs.nixlore.dev> <459144.rc2499063759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459144#discussion_r2499396355
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-db/package.nix b/pkgs/by-name/he/helix-db/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  patches = [
> +    #There are no feature yet
> +    ./disable-updates.patch
> +  ];
> +
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];

I'm not sure why it works without the env variable now 🐧 

UPD: https://github.com/NixOS/nixpkgs/issues/303975
