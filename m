From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] tree-sitter-grammars.tree-sitter-gitattributes: 0-unstable-2022-05-06 -> 0-unstable-2025-08-17
Date: Wed, 24 Jun 2026 18:23:19 +0000
Message-ID: <535038.patch.3f802ceeb56f@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/3f802ceeb56f9794f77a78f897ce160c00dde5ef
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index c3105c46345e..4da745838d8d 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -847,10 +847,10 @@
   };
 
   gitattributes = {
-    version = "0-unstable-2022-05-06";
-    url = "github:mtoohey31/tree-sitter-gitattributes";
-    rev = "deb04fdbff485310ee5bac74ddc6ab624a602b7b";
-    hash = "sha256-4auPT/qeURtVMs+mi/zS4B08v0cMVkHOjSidV5FELO0=";
+    version = "0-unstable-2025-08-17";
+    url = "github:tree-sitter-grammars/tree-sitter-gitattributes";
+    rev = "1b7af09d45b579f9f288453b95ad555f1f431645";
+    hash = "sha256-eHDcJgHpWemOYtKACVhl5Muri1W1Igrjm/p0rAbvrNY=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
