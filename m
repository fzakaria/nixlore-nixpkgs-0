From: "emo-mruczek" <krokcia1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patchelf: 0.15.2 -> 0.19.1
Date: Thu, 24 Sep 2026 11:03:17 +0000
Message-ID: <566481.patch.c750bfc196a6@nixpkgs.nixlore.dev>
In-Reply-To: <566481@nixpkgs.nixlore.dev>
References: <566481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566481/commits/c750bfc196a6654edf4bdf60ab2064c44bbbc89c
X-GitHub-Login: emo-mruczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 5cf6d8bc502f..ec1f92c362b7 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "patchelf";
-  version = "0.15.2";
+  version = "0.19.1";
 
   src = fetchurl {
     url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+    hash = "sha256-LM4B3pNlOCn2q2iiDC7CdeHACpRhEHBKJ+ko0ubohxY=";
   };
 
   strictDeps = true;
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NixOS/patchelf";
     license = lib.licenses.gpl3Plus;
     mainProgram = "patchelf";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ emo-mruczek ];
     platforms = lib.platforms.all;
   };
 })
