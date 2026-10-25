From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] haskellPackages: regenerate after pcre v1 removal
Date: Sun, 25 Oct 2026 16:50:22 +0000
Message-ID: <578893.patch.5f6d3c4717a9@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/5f6d3c4717a94055cf6aee4c280a104ee9510578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7464813ddf49..3b17988825e7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -12179,7 +12179,7 @@ self: {
       )
       {
         inherit (pkgs) libxcrypt;
-        inherit (pkgs) pcre;
+        pcre = null;
       };
 
   Etage = callPackage (
@@ -454528,7 +454528,7 @@ self: {
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) pcre; };
+  ) { pcre = null; };
 
   math-extras = callPackage (
     {
@@ -527571,7 +527571,7 @@ self: {
       description = "Portable regex library for Perl 5 compatible regular expressions";
       license = lib.licenses.bsd3;
     }
-  ) { inherit (pkgs) pcre; };
+  ) { pcre = null; };
 
   pcre-light-extra = callPackage (
     {
@@ -587495,7 +587495,7 @@ self: {
       description = "PCRE Backend for \"Text.Regex\" (regex-base)";
       license = lib.licenses.bsd3;
     }
-  ) { inherit (pkgs) pcre; };
+  ) { pcre = null; };
 
   regex-pcre-builtin = callPackage (
     {
