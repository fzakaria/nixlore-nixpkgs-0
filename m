From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] jetbrains.dataspell: 2026.1.2 -> 2026.1.3.1
Date: Sat, 31 Oct 2026 12:08:34 +0000
Message-ID: <581386.patch.226be5748be5@nixpkgs.nixlore.dev>
In-Reply-To: <581386@nixpkgs.nixlore.dev>
References: <581386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581386/commits/226be5748be54a6249f80d23567e687f0bd341aa
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Different versions and package structure on master
---
 .../editors/jetbrains/ides/dataspell.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/dataspell.nix b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
index 18dd09b48cf9..7e39ab2caddf 100644
--- a/pkgs/applications/editors/jetbrains/ides/dataspell.nix
+++ b/pkgs/applications/editors/jetbrains/ides/dataspell.nix
@@ -14,20 +14,20 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.2.tar.gz";
-      hash = "sha256-D5eONrO+5EL1cuskUU4cRYLgcbG7RCvlucnmw9t2COM=";
+      url = "https://download.jetbrains.com/python/dataspell-2026.1.3.1.tar.gz";
+      hash = "sha256-2YfeqW/fHD+SsZSZnBxqitRVq4oEovBr1GGKr3yyq6s=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.2-aarch64.tar.gz";
-      hash = "sha256-SSmIPF0pDMolxeXL21UaHMbZdtYbChWVxTKZOsPhH+I=";
+      url = "https://download.jetbrains.com/python/dataspell-2026.1.3.1-aarch64.tar.gz";
+      hash = "sha256-OKnwjskJn794zmwT8BDgn1CI1dhhh2OKSVCLL9I7FCs=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.2.dmg";
-      hash = "sha256-2qzwzGMYuy1qEuTprxwNa5gOPgCZq2MadSKN8FT8w8c=";
+      url = "https://download.jetbrains.com/python/dataspell-2026.1.3.1.dmg";
+      hash = "sha256-jQg5bWFV0wc9j5RfI0MpThyzfrdcYb9C1x+lX6JUsSQ=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.2-aarch64.dmg";
-      hash = "sha256-MGWufS0nlswdqhACNQWtlXJwfPiYw8wUx7olIxPS15k=";
+      url = "https://download.jetbrains.com/python/dataspell-2026.1.3.1-aarch64.dmg";
+      hash = "sha256-qQ9gqK2I43xErsDMdwmU3FJxuaRnaWsp36HsMeQV/Zk=";
     };
   };
   # update-script-end: urls
@@ -41,8 +41,8 @@ mkJetBrainsProduct {
   product = "DataSpell";
 
   # update-script-start: version
-  version = "2026.1.2";
-  buildNumber = "261.25134.18";
+  version = "2026.1.3.1";
+  buildNumber = "261.27258.145";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
