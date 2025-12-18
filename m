From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] vimPlugins: adjust nvim-treesitter dependencies
Date: Thu, 18 Dec 2025 22:56:48 +0000
Message-ID: <472194.c3672608612@nixpkgs.nixlore.dev>
In-Reply-To: <472194@nixpkgs.nixlore.dev>
References: <472194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472194#issuecomment-3672608612
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this in a plugin's test file 

> -- Make sure nvim-treesitter is loaded, which populates vim.treesitter's ft_to_lang table.
>   require "nvim-treesitter"

@mrcjkb should i be looking closer at the plugin's that use the `vim.treesitter` api for whether they require `nvim-treesitter` ? I was just looking for anything that didn't `require "nvim-treesitter"` in their code anywhere.
