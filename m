From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.davey package init 0.1.5
Date: Tue, 07 Apr 2026 19:45:22 +0000
Message-ID: <507646.rc3047477202@nixpkgs.nixlore.dev>
In-Reply-To: <507646.rc3047468230@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev> <507646.rc3047468230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646#discussion_r3047477202
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "--manifest-path"
> +    "davey-python/Cargo.toml"
> +  ];
> +
> +  pythonImportsCheck = [ "davey" ];
> +
> +  meta = {
> +    description = "A Discord Audio & Video End-to-End Encryption (DAVE) Protocol Rust implementation";

> Not start with the definite or an indefinite article.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
