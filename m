From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-nix: 0.0.2 -> 0.3.0
Date: Sat, 19 Jul 2025 22:20:53 +0000
Message-ID: <426750.r3035598280@nixpkgs.nixlore.dev>
In-Reply-To: <426750@nixpkgs.nixlore.dev>
References: <426750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426750#pullrequestreview-3035598280
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

By the way, you should probably propose to make the same swap in [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter/blob/42fc28ba918343ebfd5565147a42a26580579482/lua/nvim-treesitter/parsers.lua#L1538). If you post a PR there it will end up in nixpkgs eventually through CI and an update script.

Thanks for releasing this a new version of `tree-sitter-nix` before merging [this PR](https://github.com/nix-community/tree-sitter-nix/pull/145#issue-3242563666). When I updated the grammars it broke 700 staging-next builds (and kinda pissed off the folks at textual) because it didn't work with the tree-sitter python bindings in nixpkgs. This one is just 6 builds and only a single grammar, but still just a heads-up: at time of writing this comment, the [pypi package](https://pypi.org/project/tree-sitter/) for treesitter is still 0.24.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426750`
Commit: `bf0d97b5bf3d6ed63b7fab4ae1e699cd324bcee2`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- diffsitter
- python312Packages.tree-sitter-grammars.tree-sitter-nix
- python312Packages.tree-sitter-grammars.tree-sitter-nix.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nix
- python313Packages.tree-sitter-grammars.tree-sitter-nix.dist
- tree-sitter-grammars.tree-sitter-nix

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
