From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-lspconfig: patch the default command for flow
Date: Thu, 11 Dec 2025 23:55:42 +0000
Message-ID: <470013.c3644290131@nixpkgs.nixlore.dev>
In-Reply-To: <470013@nixpkgs.nixlore.dev>
References: <470013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470013#issuecomment-3644290131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it twice, maybe we should upstream a dynamic `cmd` default directly to `nvim-lspconfig`:

Something that would amount to _if `vim.fs.executable("flow")` then `flow` else `'npx', '--no-install',`_. WDYT?

EDIT: opened https://github.com/neovim/nvim-lspconfig/pull/4233 (to be tested)
