From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] openscad-unstable: clean up meta
Date: Thu, 26 Nov 2026 19:48:24 +0000
Message-ID: <593792.patch.e02c507a70d2@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/e02c507a70d293ebe7da7b2edfa8c09dd2e04332
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 9753dfdca1c9..f4196ef4b4d2 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -196,8 +196,8 @@ clangStdenv.mkDerivation rec {
       interested in creating computer-animated movies.
     '';
     homepage = "https://openscad.org/";
-    # note that the *binary license* is gpl3 due to CGAL
-    license = lib.licenses.gpl3;
+    # note that the *binary license* is gpl3Plus due to CGAL
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       eclairevoyant
@@ -206,5 +206,6 @@ clangStdenv.mkDerivation rec {
       raskin
     ];
     mainProgram = "openscad";
+    mainDarwinApp = "OpenSCAD.app";
   };
 }
