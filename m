From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radare2: 6.2.4 -> 6.2.6
Date: Fri, 06 Nov 2026 12:39:07 +0000
Message-ID: <583996.patch.b8ebfdbd5cda@nixpkgs.nixlore.dev>
In-Reply-To: <583996@nixpkgs.nixlore.dev>
References: <583996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583996/commits/b8ebfdbd5cda05c72b03d0ca9033b8373a167453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iaito/package.nix                   | 4 ++--
 pkgs/development/tools/analysis/radare2/default.nix | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
index 326e168463b2..8191ae165f64 100644
--- a/pkgs/by-name/ia/iaito/package.nix
+++ b/pkgs/by-name/ia/iaito/package.nix
@@ -13,14 +13,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "iaito";
-  version = "6.2.4";
+  version = "6.2.6";
 
   srcs = [
     (fetchFromGitHub {
       owner = "radareorg";
       repo = "iaito";
       tag = finalAttrs.version;
-      hash = "sha256-LFRbRMwB2Lg1cmoP2LmleGJuIBi/4DZXnTcZYXsSDmY=";
+      hash = "sha256-b5jxkgtHEMCZ6egJWHdjbgh1xXlmCZaEUThxcFvuqB8=";
       name = "main";
     })
     (fetchFromGitHub {
diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index ed304432e4c8..614b7dbbdae7 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -41,8 +41,8 @@ let
   sdb = fetchFromGitHub {
     owner = "radareorg";
     repo = "sdb";
-    tag = "2.5.8"; # https://github.com/radareorg/radare2/blob/master/subprojects/sdb.wrap
-    hash = "sha256-WjjFDPKtv29wk1/Ktiv3XWACh4x5BmLOAyiI7t08qs0=";
+    tag = "2.6.2"; # https://github.com/radareorg/radare2/blob/master/subprojects/sdb.wrap
+    hash = "sha256-cL3lMfWpxTij9TdeFg6kO6ePkqspD6AppxdsKeitW30=";
   };
 
   qjs = fetchFromGitHub {
@@ -54,13 +54,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "radare2";
-  version = "6.2.4";
+  version = "6.2.6";
 
   src = fetchFromGitHub {
     owner = "radareorg";
     repo = "radare2";
     tag = finalAttrs.version;
-    hash = "sha256-AI2kA1ebEIb5pepvqeUycirk0MlOzF8fUCuo0qVFr8k=";
+    hash = "sha256-MAdWuiELtFrhdsjF/K92/5XKKk2gSe/470bakmJW070=";
   };
 
   mesonFlags = [
