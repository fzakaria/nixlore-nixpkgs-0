From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 10 Dec 2026 10:51:40 +0000
Message-ID: <600281.patch.c85145cc59df@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/c85145cc59dfc76550b896b500e385b94aab4001
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/generated.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 92667e801499..e36dbd2af9c3 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -1060,14 +1060,14 @@
     };
     go = buildGrammar {
       language = "go";
-      version = "0.0.0+rev=2346a3a";
+      version = "0.0.0+rev=8a58344";
       src = fetchFromGitHub {
-        owner = "tree-sitter";
+        owner = "stefanvanburen";
         repo = "tree-sitter-go";
-        rev = "2346a3ab1bb3857b48b29d779a1ef9799a248cd7";
-        hash = "sha256-fifTM/m2Mxd7kpJBlzwWGheAKGq6QbbzyxpBSyplYa0=";
+        rev = "8a58344a705a0a2bc6cbfe8a47889505c7e989d5";
+        hash = "sha256-VSyJDDKZLtlcBVfrGvNyTxLVYpfVHWLZM6EMn3Uj8Mg=";
       };
-      meta.homepage = "https://github.com/tree-sitter/tree-sitter-go";
+      meta.homepage = "https://github.com/stefanvanburen/tree-sitter-go";
     };
     goctl = buildGrammar {
       language = "goctl";
