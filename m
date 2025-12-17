From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 17:37:40 +0000
Message-ID: <470883.rc2627966829@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2621956101@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2621956101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2627966829
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -13,7 +13,10 @@
>  log = logging.getLogger("vim-updater")
>  
>  NURR_JSON_URL = (
> -    "https://raw.githubusercontent.com/nvim-neorocks/nurr/main/tree-sitter-parsers.json"
> +    "https://raw.githubusercontent.com/lumen-oss/nurr/main/tree-sitter-parsers.json"

Btw, Given that I am still maintaining NURR, I wouldn't see this as a blocker for this PR.
We can add our own script for fetching parsers & queries in a follow-up PR.
