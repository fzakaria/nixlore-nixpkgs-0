From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"tree-sitter:_0.25.10_=E2=86=92_0.26.3"?=
Date: Tue, 17 Feb 2026 14:46:07 +0000
Message-ID: <491346.c3915137132@nixpkgs.nixlore.dev>
In-Reply-To: <491346@nixpkgs.nixlore.dev>
References: <491346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491346#issuecomment-3915137132
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think reverting this makes sense, as nvim-treesitter requires that the tree-sitter-cli be version 0.26.1 or higher, and having the tree-sitter version be dependent on the neovim version is awkward as they are not aligned on their release cycles. Maybe introducing a second version of tree-sitter (at 0.25) would be better, though I'm not sure.
