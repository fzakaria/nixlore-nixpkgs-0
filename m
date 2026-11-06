From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2p: 2.14.0 -> 2.14.1
Date: Fri, 06 Nov 2026 05:13:50 +0000
Message-ID: <583871.patch.44ca89b813fa@nixpkgs.nixlore.dev>
In-Reply-To: <583871@nixpkgs.nixlore.dev>
References: <583871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583871/commits/44ca89b813faf200531d25f32fd3443dbcd656fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i2/i2p/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i2/i2p/package.nix b/pkgs/by-name/i2/i2p/package.nix
index b1d80f19fec8..c63694b72437 100644
--- a/pkgs/by-name/i2/i2p/package.nix
+++ b/pkgs/by-name/i2/i2p/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "i2p";
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchzip {
     urls = [
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://files.i2p-projekt.de/"
       "https://download.i2p2.no/releases/"
     ]);
-    hash = "sha256-Bg6VunNI+nbNtFWjOUcOF23H568XV8KHsDDods/E8I4=";
+    hash = "sha256-azvroJaKUqhMMW+/Oua8cvhqluPuXgkdeRsvWb09sHY=";
   };
 
   strictDeps = true;
