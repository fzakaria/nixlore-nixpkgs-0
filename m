From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"tree-sitter:_0.25.10_=E2=86=92_0.26.3"?=
Date: Tue, 17 Feb 2026 10:39:13 +0000
Message-ID: <491346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491346
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#482787

We need to stick to 0.25.x until we get neovim 0.12 (or introduce multiple versions of treesitter).

See https://github.com/neovim/neovim/issues/36914

CC: @trofi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491346
base-commit: aa27cda9576ba4b7e18b2a936a1f72e9aedcf754
