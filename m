From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] vimPlugins: adjust nvim-treesitter dependencies
Date: Thu, 18 Dec 2025 23:07:47 +0000
Message-ID: <472194.c3672638552@nixpkgs.nixlore.dev>
In-Reply-To: <472194@nixpkgs.nixlore.dev>
References: <472194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472194#issuecomment-3672638552
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Make sure nvim-treesitter is loaded, which populates vim.treesitter's ft_to_lang table
> 
> It looks like that's [an outdated comment that was left over](https://github.com/cshuaimin/ssr.nvim/pull/35#pullrequestreview-1663146372). I think searching for `require`s should be enough.

Thanks, i'll finish the cleanup, then.
