From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] tree-sitter-grammars.tree-sitter-pem: 0-unstable-2023-02-05 -> 0-unstable-2025-08-17
Date: Wed, 24 Jun 2026 18:23:28 +0000
Message-ID: <535038.patch.c23cf06cc923@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/c23cf06cc923fb4b1630fd082de79a6fede6f91a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 19e697445505..26d6971dd67e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1933,10 +1933,10 @@
   };
 
   pem = {
-    version = "0-unstable-2023-02-05";
-    url = "github:mtoohey31/tree-sitter-pem";
-    rev = "62842ea106ff66876f9af4cccdf87913d1ed912e";
-    hash = "sha256-yxxm3Iu3FQxdWM0d2VeptZj/ePTa58NFhLgYBzaeSeU=";
+    version = "0-unstable-2025-08-17";
+    url = "github:tree-sitter-grammars/tree-sitter-pem";
+    rev = "e525b177a229b1154fd81bc0691f943028d9e685";
+    hash = "sha256-2fhqFGLdQ5eugv405osviYUcAPMdm1N0VfGoVuI84Qk=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
