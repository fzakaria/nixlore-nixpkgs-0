From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 15 Dec 2025 11:12:09 +0000
Message-ID: <470883.rc2618982045@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2618814912@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2618814912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2618982045
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -57,17 +57,34 @@ let
> [...]
> +            fi
> +          done
> +
> +          rmdir runtime/queries 2>/dev/null || true
> +          rmdir runtime 2>/dev/null || true
> +        fi
> +      '';
>      };

I support everything described, as long as there will be `nvim-treesitter.withEverything` (like `withAllGrammars`) for lazy people like me
