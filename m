From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-nim: 0.6.2-unstable-2025-07-29 -> 0.6.2-unstable-2026-01-11
Date: Wed, 25 Feb 2026 10:00:16 +0000
Message-ID: <493969.patch.4849feb030b5@nixpkgs.nixlore.dev>
In-Reply-To: <493969@nixpkgs.nixlore.dev>
References: <493969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493969/commits/4849feb030b58c2c98977e594e72ee08ed90715d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index ddd1e0082771..84dd4b549da8 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1660,10 +1660,10 @@
   };
 
   nim = {
-    version = "0.6.2-unstable-2025-07-29";
+    version = "0.6.2-unstable-2026-01-11";
     url = "github:alaviss/tree-sitter-nim";
-    rev = "4ad352773688deb84a95eeaa9872acda5b466439";
-    hash = "sha256-dinMmbD36o1QkcLk2mgycgHZ9sW5Mg6lfnxssynaj58=";
+    rev = "9b4ede21a6ca866d29263f6b66c070961bc622b4";
+    hash = "sha256-3BHcQrLNcXe1RMkV7ECCMzzEukgTlARH3+DDo2M5b0w=";
     meta = {
       license = lib.licenses.mpl20;
       maintainers = with lib.maintainers; [
