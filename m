From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-treesitter: switch to main branch
Date: Fri, 03 Oct 2025 07:01:08 +0000
Message-ID: <435851.c3364509491@nixpkgs.nixlore.dev>
In-Reply-To: <435851@nixpkgs.nixlore.dev>
References: <435851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435851#issuecomment-3364509491
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also
> > > [nvim-treesitter/nvim-treesitter#7944 (comment)](https://github.com/nvim-treesitter/nvim-treesitter/issues/7944#issuecomment-2957926774)
> > > > No, don't do that! I do not want "distributions" blindly switching to the main branch, which is an incompatible rewrite and will be massively breaking to users.
> > > > Instead, they should fix their mess where they do not install the parser versions that are specified here; queries are only guaranteed to be compatible with the exact commit tracked in the lockfile.
> > 
> > 
> > [#415438 (comment)](https://github.com/NixOS/nixpkgs/issues/415438#issuecomment-2957961815)
> 
> i suppose we could change the fetcher to get [this file](https://github.com/nvim-treesitter/nvim-treesitter/blob/main/lua/nvim-treesitter/parsers.lua) and attempt to parse it for generated treesitter parsers. thoughts?

If anyone stumbles across this, there's an implementation of this parsing here: https://github.com/iofq/nvim-treesitter-main/blob/master/generate-parsers/generate-parsers.lua
