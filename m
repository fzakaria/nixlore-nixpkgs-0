From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-dune: 0-unstable-2026-05-21 -> 0.1.1
Date: Tue, 24 Nov 2026 06:46:40 +0000
Message-ID: <592447.patch.9aa5fee76f0f@nixpkgs.nixlore.dev>
In-Reply-To: <592447@nixpkgs.nixlore.dev>
References: <592447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592447/commits/9aa5fee76f0f7010a5cf55c1d7566a770f5162aa
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..9ec9348cb11b 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -594,11 +594,10 @@
     };
   };
 
-  dune = {
-    version = "0-unstable-2026-05-21";
-    url = "github:tmcgilchrist/tree-sitter-dune";
-    rev = "dd00f0d232e5f081b583966a414994338614b35b";
-    hash = "sha256-yJYuK1uPgN2DH8SIq67prQ1eEazPeBQNlPgGdkEjjHg=";
+  dune = rec {
+    version = "0.1.1";
+    url = "github:ocaml-dune/tree-sitter-dune?ref=${version}";
+    hash = "sha256-8mQLq+vu7ypfkXZ9Lx1FYlh5m/Z4f/7CyYnB4Ve/D+A=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
