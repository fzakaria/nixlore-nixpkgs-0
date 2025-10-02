From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coc-{explorer,git,sh,spell-checker}: migrate from nodePackages
Date: Thu, 02 Oct 2025 15:47:52 +0000
Message-ID: <447826.rc2399275699@nixpkgs.nixlore.dev>
In-Reply-To: <447826.patch.c82863e17ded@nixpkgs.nixlore.dev>
References: <447826@nixpkgs.nixlore.dev> <447826.patch.c82863e17ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447826#discussion_r2399275699
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -74,11 +74,15 @@ mapAliases {
> [...]
> +  inherit (pkgs) coc-explorer; # added 2025-10-01
> +  inherit (pkgs) coc-git; # added 2025-10-01
>    coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
>    inherit (pkgs) coc-pyright; # added 2024-07-14
>    coc-metals = throw "coc-metals was removed because it was deprecated upstream. vimPlugins.nvim-metals is its official replacement."; # Added 2024-10-16
>    coc-python = throw "coc-python was removed because it was abandoned upstream on 2020-12-24. Upstream now recommends using coc-pyright or coc-jedi instead."; # added 2024-10-15
>    coc-rls = throw "coc-rls was removed because rls was deprecated in 2022. You should use coc-rust-analyzer instead, as rust-analyzer is maintained."; # added 2025-10-01
> +  inherit (pkgs) coc-sh;

```suggestion
  inherit (pkgs) coc-sh; # added 2025-10-01
```
