From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-12-27 -> 0-unstable-2026-01-03
Date: Thu, 08 Jan 2026 13:06:50 +0000
Message-ID: <477513.c3723801852@nixpkgs.nixlore.dev>
In-Reply-To: <477513@nixpkgs.nixlore.dev>
References: <477513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477513#issuecomment-3723801852
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also change `nvim-treesitter-textobjects` back to depending on the "main" version of `nvim-treesitter` instead of the new `nvim-treesitter-legacy` plugin?

I was a bit confused by #477651 because the current revision points to the main branch of `nvim-treesitter-textobjects` which already describes how to use it as a treesitter plugin instead of the "legacy" configuration, and was working without issues for me after migrating my lua config.
Same for the new revision in this PR. 

@DarkKirb
