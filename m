From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/labels: add "6.topic: tree-sitter" label
Date: Sun, 21 Dec 2025 18:04:02 +0000
Message-ID: <473040.patch.e8518435e8a3@nixpkgs.nixlore.dev>
In-Reply-To: <473040@nixpkgs.nixlore.dev>
References: <473040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473040/commits/e8518435e8a38113be58d4f74d622b61a9ee5830
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add automatic labeling for tree-sitter related changes including:
- Tree-sitter core parsing tools
- Python tree-sitter modules and bindings
- Vim/Neovim tree-sitter plugins
- Emacs tree-sitter packages
- Tree-sitter documentation
---
 .github/labeler.yml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 542e327e5026..255c76c1cdf7 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -527,6 +527,19 @@
               - pkgs/test/texlive/**
               - pkgs/tools/typesetting/tex/**/*
 
+"6.topic: tree-sitter":
+  - any:
+      - changed-files:
+          - any-glob-to-any-file:
+              - doc/packages/python-tree-sitter.section.md
+              - pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/**/*
+              - pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/**/*
+              - pkgs/applications/editors/vim/plugins/nvim-treesitter/**/*
+              - pkgs/by-name/*/*tree-sitter*/**/*
+              - pkgs/by-name/ne/neovim-unwrapped/treesitter-parsers.nix
+              - pkgs/development/python-modules/*tree-sitter*/**/*
+              - pkgs/development/tools/parsing/tree-sitter/**/*
+
 "6.topic: updaters":
   - any:
       - changed-files:
