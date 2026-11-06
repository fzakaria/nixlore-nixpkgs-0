From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: 4.8.4 -> 4.8.5
Date: Fri, 06 Nov 2026 16:22:48 +0000
Message-ID: <584079.patch.3830ab797ac1@nixpkgs.nixlore.dev>
In-Reply-To: <584079@nixpkgs.nixlore.dev>
References: <584079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584079/commits/3830ab797ac158653f5b545c023384a8b7de955c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctranslate2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index fe70f6421ae1..8da48378b547 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -52,7 +52,7 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
-  version = "4.8.4";
+  version = "4.8.5";
 
   __strutcturedAttrs = true;
   strictDeps = true;
@@ -62,7 +62,7 @@ stdenv'.mkDerivation (finalAttrs: {
     repo = "CTranslate2";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-CwLl+M/36+2Azk6xxm7h62rz89qM5sXJKATUsDezeKQ=";
+    hash = "sha256-pgD12JYTg5cQDgM6d3cezR0z/lNUDRjA6RRMDh2+yuw=";
   };
 
   patches = [
