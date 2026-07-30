From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Thu, 30 Jul 2026 21:53:47 +0000
Message-ID: <547258.c5136654641@nixpkgs.nixlore.dev>
In-Reply-To: <547258@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#issuecomment-5136654641
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the nvim-treesitter grammar updater get bundled into vim-plugins-updater? That is, should I add the lua dependency to PATH for vim-plugins-updater?

Actually, if that is the case, then the current solution of looking directly at the derivation won't work since it'll have the previous version of the derivation. I'd need to either go back to looking at the nvim-treesitter repo (like in the first commit, although ideally using the correct rev/tag) or have the script itself ask nix to build the derivation.
