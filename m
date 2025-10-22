From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.rust-tools-nvim: deprecated by upstream (will be broken with nvim-lspconfig v3)
Date: Wed, 22 Oct 2025 10:52:04 +0000
Message-ID: <454172.c3431764089@nixpkgs.nixlore.dev>
In-Reply-To: <454172@nixpkgs.nixlore.dev>
References: <454172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454172#issuecomment-3431764089
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While rust-tools is indeed archived, the warning you are seeing is unrelated. It is due to using the lspconfig plugin's old framework.

Perhaps I'm missing something, but the stack trace I've provided seems to indicate that the call to `require('lspconfig')` is located in rust-tools internals. A cursory glance at the rust-tools repo seems to confirm this: https://github.com/simrat39/rust-tools.nvim/blob/676187908a1ce35ffcd727c654ed68d851299d3e/lua/rust-tools/lsp.lua#L2
I've verified that my nvim config itself does not use `require('lspconfig')` anywhere.
