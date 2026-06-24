From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tree-sitter-grammars.tree-sitter-wit: 0-unstable-2022-10-31 -> 1.3.0
Date: Wed, 24 Jun 2026 18:31:32 +0000
Message-ID: <535039.patch.3c8a4cc4af73@nixpkgs.nixlore.dev>
In-Reply-To: <535039@nixpkgs.nixlore.dev>
References: <535039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535039/commits/3c8a4cc4af7367d3f704e388b139598753d88c16
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to official bytecodealliance upstream.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index d2a78b5b174b..b31ed33b99e0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3094,10 +3094,11 @@
   };
 
   wit = {
-    version = "0-unstable-2022-10-31";
-    url = "github:hh9527/tree-sitter-wit";
-    rev = "c917790ab9aec50c5fd664cbfad8dd45110cfff3";
-    hash = "sha256-5+cw9vWPizK7YlEhiNJheYVYOgtheEifd4g1KF5ldyE=";
+    version = "1.3.0";
+    url = "github:bytecodealliance/tree-sitter-wit";
+    hash = "sha256-FG73R38Bw60+aT5YB/xpENCnQwoGMVjXRLjP1GdJEn4=";
+    # Fails strict schema validation due to Neovim ecosystem extensions
+    checkTreeSitterJson = false;
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
