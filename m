From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ghostty: 1.2-unstable-2026-01-02 -> 1.3.0-unstable-2026-04-24
Date: Fri, 24 Apr 2026 23:48:37 +0000
Message-ID: <513230.patch.0142ab9959c0@nixpkgs.nixlore.dev>
In-Reply-To: <513230@nixpkgs.nixlore.dev>
References: <513230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513230/commits/0142ab9959c003f344187abf2f94faaea75014af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 905c0625cd70..78e3cbc41e04 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -794,10 +794,10 @@
   };
 
   ghostty = {
-    version = "1.2-unstable-2026-01-02";
+    version = "1.3.0-unstable-2026-04-24";
     url = "github:bezhermoso/tree-sitter-ghostty";
-    rev = "c14d6cb4dd36ff9dd569978491aa52e4726cbe86";
-    hash = "sha256-sVPr8jR6z0G68z3ZTdlMOXWguNGbZ/5apffNefm9apU=";
+    rev = "753055073a26100e51bdf1a92f4234cd6789c1f9";
+    hash = "sha256-+zy5dqyHUOC6Li31U6/GOAfqPSLZRKfpnyjKgtFSFeM=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
