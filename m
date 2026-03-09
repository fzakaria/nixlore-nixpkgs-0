From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use evalModule to typecheck plugins config
Date: Mon, 09 Mar 2026 16:14:57 +0000
Message-ID: <488793.rc2906471186@nixpkgs.nixlore.dev>
In-Reply-To: <488793.rc2890907218@nixpkgs.nixlore.dev>
References: <488793@nixpkgs.nixlore.dev> <488793.rc2890907218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488793#discussion_r2906471186
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
> @@ -0,0 +1,115 @@
> [...]
> +          }
> +        ]
> +      '';
> +      description = ''
> +        List of vim plugins to install optionally associated with
> +        configuration to be placed in init.vim.
> +
> +        This option is mutually exclusive with {var}`configure`.

it is not ty :)
