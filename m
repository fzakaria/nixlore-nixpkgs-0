From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-nim: 0-unstable-2025-07-29 -> 0.6.2-unstable-2026-01-11
Date: Wed, 18 Feb 2026 03:56:28 +0000
Message-ID: <491611.patch.01811559008d@nixpkgs.nixlore.dev>
In-Reply-To: <491611@nixpkgs.nixlore.dev>
References: <491611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491611/commits/01811559008d19062c1f1699f779db1c3ee9fea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..356e14d0e1be 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1572,9 +1572,9 @@
   };
 
   nim = {
-    version = "0-unstable-2025-07-29";
-    url = "github:alaviss/tree-sitter-nim/4ad352773688deb84a95eeaa9872acda5b466439";
-    hash = "sha256-dinMmbD36o1QkcLk2mgycgHZ9sW5Mg6lfnxssynaj58=";
+    version = "0.6.2-unstable-2026-01-11";
+    url = "github:alaviss/tree-sitter-nim/9b4ede21a6ca866d29263f6b66c070961bc622b4";
+    hash = "sha256-3BHcQrLNcXe1RMkV7ECCMzzEukgTlARH3+DDo2M5b0w=";
     meta = {
       license = lib.licenses.mpl20;
       maintainers = with lib.maintainers; [
