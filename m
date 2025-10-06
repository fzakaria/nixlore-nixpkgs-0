From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: 1.7.2 -> 1.8.0
Date: Mon, 06 Oct 2025 02:43:27 +0000
Message-ID: <448381.rc2404828563@nixpkgs.nixlore.dev>
In-Reply-To: <448381.patch.f06f75069477@nixpkgs.nixlore.dev>
References: <448381@nixpkgs.nixlore.dev> <448381.patch.f06f75069477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448381#discussion_r2404828563
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
> @@ -37,11 +37,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>      "--skip test_update_cache"
> +    "--skip test_update_language_arg"
>    ];
>  
>    meta = with lib; {
>      description = "Very fast implementation of tldr in Rust";
> -    homepage = "https://github.com/dbrgn/tealdeer";
> +    homepage = "https://github.com/tealdeer-rs/tealdeer";

LGTM

FYI - The Github of the project was moved to the above location.
