From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: fix hard depenency on pickers
Date: Wed, 10 Sep 2025 18:03:07 +0000
Message-ID: <441802.c3275989006@nixpkgs.nixlore.dev>
In-Reply-To: <441802@nixpkgs.nixlore.dev>
References: <441802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441802#issuecomment-3275989006
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opinions on https://github.com/chrisgrieser/nvim-tinygit?tab=readme-ov-file#installation ?
> 
> Looks like they mention that they support multiple pickers, but a specific feature only works with telescope.
> 
> > Requirements
> > ```
> > nvim 0.10+
> > A plugin implementing vim.ui.select, such as:
> >     [snacks.picker](http://github.com/folke/snacks.nvim)
> >     [mini.pick](http://github.com/echasnovski/mini.pick)
> >     [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) with [telescope-ui-select](https://github.com/nvim-telescope/telescope-ui-select.nvim)
> >     [fzf-lua](https://github.com/ibhagwan/fzf-lua)
> > For interactive staging: [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) (PRs adding support for other pickers are welcome.)
> > ```

If the plugin isn't itself a telescope extension (its main functionality doesn't depend on telescope), then I'd say remove the dependency.
