From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 21:39:02 +0000
Message-ID: <442943.rc4406355679@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc4401680082@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc4401680082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4406355679
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -46,10 +84,37 @@ let
> [...]
> 
> +  /**
> +    # Example
> +
> +    ```nix
> +    nodeEntryPointOf pkgs.nodePackages.prettier-plugin-toml
> +    =>
> +    /nix/store/<NAR_HASH>-prettier-plugin-toml-<VERSION>/lib/node_modules/prettier-plugin-toml/./lib/index.cjs

If I remember correctly, then yes it is difficult to avoid the redundant `./` in output

The `## Blame NodeJS` comment, if I remember correctly, is a hint to my future self of inconsistencies that are allowed for defining paths
