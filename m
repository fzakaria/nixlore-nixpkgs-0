From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: add darwin support
Date: Tue, 28 Jul 2026 12:30:30 +0000
Message-ID: <546651.rc3665491516@nixpkgs.nixlore.dev>
In-Reply-To: <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
References: <546651@nixpkgs.nixlore.dev> <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546651#discussion_r3665491516
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -117,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
>        whispersofthedawn
>        zstg
>      ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];

nit: in practice i _think_ you can just do `++ lib.platforms.darwin`. we don't really support anything else.
