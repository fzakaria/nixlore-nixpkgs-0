From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Thu, 06 Aug 2026 17:17:45 +0000
Message-ID: <547258.c5207752778@nixpkgs.nixlore.dev>
In-Reply-To: <547258@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#issuecomment-5207752778
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, if that is the case, then the current solution of looking directly at the derivation won't work since it'll have the previous version of the derivation. I'd need to either go back to looking at the nvim-treesitter repo (like in the first commit, although ideally using the correct rev/tag) or have the script itself ask nix to build the derivation.

We already have a path to the nixpkgs root directory, so why not just `nix-build -A vimPlugins.nvim-treesitter` and access the resulting nix drv path?
