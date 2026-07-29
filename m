From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.9.2 -> 0.17.0
Date: Wed, 29 Jul 2026 17:05:06 +0000
Message-ID: <547123.rc3676475067@nixpkgs.nixlore.dev>
In-Reply-To: <547123.patch.fe00e0239594@nixpkgs.nixlore.dev>
References: <547123@nixpkgs.nixlore.dev> <547123.patch.fe00e0239594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547123#discussion_r3676475067
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -13,39 +13,45 @@
> [...]
>    cargoRoot = "src-tauri";
>    buildAndTestSubdir = finalAttrs.cargoRoot;
>  
> -  cargoHash = "sha256-XYvwgZMJXM62kC8+DR06LygtTnL+8TLWyRZAgTQWf3Q=";
> +  cargoHash = "sha256-vXw76T+CA7m0s2b8uVof20Hww3YrQJL1/bKzUzmxKXo=";
> +
> +  # Permission denied (os error 13)
> +  doCheck = false;

I can't reproduce these test failures. The only test failing for me is `pool_manager_tests::postgres_tls_connector_tests::test_tls_connector_verify_full`, and that just fails its assertion.
