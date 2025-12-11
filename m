From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 21:51:40 +0000
Message-ID: <469822.rc2612182676@nixpkgs.nixlore.dev>
In-Reply-To: <469822.rc2612171414@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.rc2612171414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2612182676
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7769,6 +7769,19 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  lsp-format-modifications-nvim = buildVimPlugin {
> +    pname = "lsp-format-modifications.nvim";
> +    version = "2025-07-05";

> Then fix the script before adding more packages that violate rules!

We're not going to block plugin additions on an unrelated effort.
