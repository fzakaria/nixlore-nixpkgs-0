From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] tree-sitter-grammars.tree-sitter-hare: 0-unstable-2024-07-30 -> 0-unstable-2025-10-07
Date: Wed, 24 Jun 2026 18:23:21 +0000
Message-ID: <535038.patch.871c440d77ee@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/871c440d77ee4233137d635dc04186e2b98bf02f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 72d2006cfe79..b4a8975525c1 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1057,10 +1057,10 @@
   };
 
   hare = {
-    version = "0-unstable-2024-07-30";
-    url = "sourcehut:~ecs/tree-sitter-hare";
-    rev = "fb6ea01461441ec7c312e64e326649f5e9011a64";
-    hash = "sha256-KQ9U3XWzqS0ozTHpaLpAIvK8T8ilbV1ex6CLFzHXPzA=";
+    version = "0-unstable-2025-10-07";
+    url = "github:tree-sitter-grammars/tree-sitter-hare";
+    rev = "eed7ddf6a66b596906aa8ca3d40521b8278adc6f";
+    hash = "sha256-qXLRb+5SgfBrOXta10P04ErV5z8eSM/J0Od5pk06OCc=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
