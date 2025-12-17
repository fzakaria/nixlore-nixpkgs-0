From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 18:23:21 +0000
Message-ID: <470883.rc2628144828@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2627984511@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2627984511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628144828
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,47 @@ self: super:
> [...]
> +      parser
> +  ) parsers;
>  
> -  # add aliases so grammars from `tree-sitter` are overwritten in `withPlugins`
> -  # for example, for ocaml_interface, the following aliases will be added
> -  #   ocaml-interface
> -  #   tree-sitter-ocaml-interface
> -  #   tree-sitter-ocaml_interface

must have deleted it accidentally, didn't even notice
