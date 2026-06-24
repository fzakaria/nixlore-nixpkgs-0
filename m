From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] tree-sitter-grammars.tree-sitter-meson: 0-unstable-2022-11-02 -> 0-unstable-2026-01-22
Date: Wed, 24 Jun 2026 18:23:26 +0000
Message-ID: <535038.patch.ad6652ae4489@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/ad6652ae4489b0b56388076471bf0c24a4d029f4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 360e11352a8a..2ea197dafca2 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1645,10 +1645,10 @@
   };
 
   meson = {
-    version = "0-unstable-2022-11-02";
-    url = "github:staysail/tree-sitter-meson";
-    rev = "1a497eecfb1b840ab12caf28f0ef45d4a5e26d28";
-    hash = "sha256-VWI4q85uOzT/n/tWYAMgGWdK1q3BAAuwC4WjErE82xk=";
+    version = "0-unstable-2026-01-22";
+    url = "github:tree-sitter-grammars/tree-sitter-meson";
+    rev = "c84f3540624b81fc44067030afce2ff78d6ede05";
+    hash = "sha256-+GMR051L89asgavX2T3zKwWl8xUFHenlCWJYELhMuyA=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
