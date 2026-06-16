From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update on 2026-06-15
Date: Tue, 16 Jun 2026 13:16:11 +0000
Message-ID: <532055.rc3420999899@nixpkgs.nixlore.dev>
In-Reply-To: <532055.rc3415868218@nixpkgs.nixlore.dev>
References: <532055@nixpkgs.nixlore.dev> <532055.rc3415868218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532055#discussion_r3420999899
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2012,10 +2013,19 @@ assertNoAdditions {
> [...]
> +            rev = "cb7a092a6e9923f611c34d0448a9084c9949c923";
> +            hash = "sha256-waldW9KmNMY7sFanW6sqVMURwhseH/BnpqDwGJd36oY=";
> +          };
>            generate = false;
> +          meta = {
> +            description = "Tree-sitter grammar for Kulala HTTP files";
> +            homepage = "https://github.com/mistweaverco/tree-sitter-kulala-http";
> +          };

> I don't know what life after nvim-treesitter refers to, but I see no harm in distributed parsers and grammars. 

It's related to fetching / building parsers/grammars/queries now that we don't have the centralized location triggering updates for all of them. We need to migrate from depending on `nvim-treesitter` update mechanism to track / update the tree-sitter ecosystem.
