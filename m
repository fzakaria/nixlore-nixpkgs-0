From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] tree-sitter-grammars.tree-sitter-jjdescription: 0-unstable-2025-02-20 -> 1.0.3
Date: Wed, 24 Jun 2026 18:23:23 +0000
Message-ID: <535038.patch.2a7d87c22313@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/2a7d87c223133e23faef3444b58ac32df9570cb7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to active ribru17 fork.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index c1654856f0b4..b575114ed34e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1306,10 +1306,9 @@
   };
 
   jjdescription = {
-    version = "0-unstable-2025-02-20";
-    url = "github:kareigu/tree-sitter-jjdescription";
-    rev = "1613b8c85b6ead48464d73668f39910dcbb41911";
-    hash = "sha256-HPghz3mOukXrY0KQllOR7Kkl2U3+ukPBrXWKnJCwsqI=";
+    version = "1.0.3";
+    url = "github:ribru17/tree-sitter-jjdescription";
+    hash = "sha256-3v/SiIQIR8ptUnzzRVTaqcznw3kXqdWlS2Ua/f6npDU=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
