From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] tree-sitter-grammars.tree-sitter-dtd: 0-unstable-2023-04-07 -> 0-unstable-2026-01-21
Date: Wed, 24 Jun 2026 18:23:17 +0000
Message-ID: <535038.patch.8fc8fcab885a@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/8fc8fcab885add04e4e39c1a637a96a422dcd8dc
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization (now part of tree-sitter-xml).
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index d2a78b5b174b..9f41eb5d1931 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -513,10 +513,10 @@
   };
 
   dtd = {
-    version = "0-unstable-2023-04-07";
-    url = "github:KMikeeU/tree-sitter-dtd";
-    rev = "6116becb02a6b8e9588ef73d300a9ba4622e156f";
-    hash = "sha256-mq617pfH/Na9JB8SDEudxbKJfaoezgjC3xVOIOZ8Qb8=";
+    version = "0-unstable-2026-01-21";
+    url = "github:tree-sitter-grammars/tree-sitter-xml";
+    rev = "5000ae8f22d11fbe93939b05c1e37cf21117162d";
+    hash = "sha256-QN+jQx1CrTbYpmM9mLUfjWcymGsa0Th7LVgk4thnQXU=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
