From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 25 Dec 2025 19:19:13 +0000
Message-ID: <470883.c3691685435@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#issuecomment-3691685435
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak your issue in nvim-treesitter is due to a bad commit I pushed recently, it should be fixed in the current commit. But opening big files with nvim-treesitter is kinda slow after updating to main, but I don't think it is related to nvim-treesitter tbh

EDIT: It looks like what is causing the slow-down, is the `vim.treesitter.start()`, so it should be an neovim issue. Could be related to: neovim/neovim#22426
