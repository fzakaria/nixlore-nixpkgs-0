From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 15:15:35 +0000
Message-ID: <502565.rc2975714525@nixpkgs.nixlore.dev>
In-Reply-To: <502565.patch.3f461ca802a9@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.patch.3f461ca802a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2975714525
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -37,14 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    "--lib"
>  
>      # Building all tests takes too long, and filtering by profile does not solve it.
>      # It also causes flaky results on Darwin in Hydra.
> -    "--test"
> -    "cli_*"
>  
> -    # Prefer the "smoke" profile over "ci" to exclude flaky tests: https://github.com/rvben/rumdl/pull/341

Why dropping this comment? It describes the background of https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2975206097.
