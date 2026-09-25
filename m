From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Fri, 25 Sep 2026 17:46:47 +0000
Message-ID: <566550.rc4107142377@nixpkgs.nixlore.dev>
In-Reply-To: <566550@nixpkgs.nixlore.dev>
References: <566550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566550#discussion_r4107142377
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
> @@ -72,5 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        gepbird
>      ];
>      platforms = with lib.platforms; linux ++ darwin;
> +    # last successful hydra build on darwin was in 2025
> +    broken = stdenvNoCC.hostPlatform.isDarwin;

This package no longer tries to build on darwin since https://github.com/NixOS/nixpkgs/pull/565247
```suggestion
```
