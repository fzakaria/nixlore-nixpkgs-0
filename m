From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 18 Dec 2025 08:44:57 +0000
Message-ID: <470883.rc2630127262@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628550051@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628550051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2630127262
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,53 @@ self: super:
>  let
>    inherit (neovimUtils) grammarToPlugin;
>  
> -  overrides = prev: {
> +  buildQueries =

> What broke?

[Everything.](https://github.com/NixOS/nixpkgs/pull/341079)

> Can you give me the startup time log?

[after-pr.log](https://github.com/user-attachments/files/24231280/after-pr.log)
[before-pr.log](https://github.com/user-attachments/files/24231282/before-pr.log)
[no-catppuccin.log](https://github.com/user-attachments/files/24231283/no-catppuccin.log)
