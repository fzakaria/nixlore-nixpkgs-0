From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.49.0 -> 0.50.0
Date: Wed, 24 Sep 2025 00:46:12 +0000
Message-ID: <445623.rc2373775522@nixpkgs.nixlore.dev>
In-Reply-To: <445623.patch.71f7c864d5e0@nixpkgs.nixlore.dev>
References: <445623@nixpkgs.nixlore.dev> <445623.patch.71f7c864d5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445623#discussion_r2373775522
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
> @@ -64,14 +61,6 @@ rustPlatform.buildRustPackage {
> [...]
> -    (fetchpatch {
> -      name = "1.89-mismatched-lifetime-syntaxes.patch";
> -      url = "https://patch-diff.githubusercontent.com/raw/vectordotdev/vector/pull/23645.patch";
> -      hash = "sha256-2ADlF4/Z1uR3LR6608lA4tseh+MnHb097PACD/Nq6/0=";
> -    })
> -  ];
> -
>    # Rust 1.80.0 introduced the unexepcted_cfgs lint, which requires crates to allowlist custom cfg options that they inspect.

We should be able to remove the comment and the first rust flag (the dead code one, not sure)
