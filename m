From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects-legacy: init at 0-unstable-2025-10-31
Date: Wed, 07 Jan 2026 17:57:48 +0000
Message-ID: <477652.rc2669526682@nixpkgs.nixlore.dev>
In-Reply-To: <477652.patch.7774da5681ab@nixpkgs.nixlore.dev>
References: <477652@nixpkgs.nixlore.dev> <477652.patch.7774da5681ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477652#discussion_r2669526682
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2772,6 +2772,10 @@ assertNoAdditions {
>      dependencies = [ self.nvim-treesitter-legacy ];
>    };
>  
> +  nvim-treesitter-textobjects-legacy = super.nvim-treesitter-textobjects.overrideAttrs {

```suggestion
  nvim-treesitter-textobjects-legacy = super.nvim-treesitter-textobjects-legacy.overrideAttrs {
```

This would make it essentially `main` branch with a `legacy` dependency instead of using the `master` branch
