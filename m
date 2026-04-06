From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim[-unwrapped]: 0.12.0 -> 0.12.1
Date: Mon, 06 Apr 2026 21:27:03 +0000
Message-ID: <507289.c4195103859@nixpkgs.nixlore.dev>
In-Reply-To: <507289@nixpkgs.nixlore.dev>
References: <507289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507289#issuecomment-4195103859
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `grug-far.nvim` failure is a golden test (expected UI compared with actual UI). Its CI [runs against Neovim 11.0](https://github.com/MagicDuck/grug-far.nvim/blob/main/.github/workflows/tests.yml), and against specific ripgrep and ast-grep versions.
> 
> I've opened a PR to update the grug-far.nvim screenshot tests: [MagicDuck/grug-far.nvim#577](https://github.com/MagicDuck/grug-far.nvim/pull/577)
> 
> But they look brittle to me and could easily break if the Neovim UI changes again. I suggest we add a line that deletes the `tests/screenshots/*` files to the `grug-far-nvim` override.

Should we do it in this PR?
