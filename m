From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis-ltr: 3.44.15 -> 3.44.16
Date: Sun, 06 Dec 2026 23:56:06 +0000
Message-ID: <598512.patch.7f3e0bb5903a@nixpkgs.nixlore.dev>
In-Reply-To: <598512@nixpkgs.nixlore.dev>
References: <598512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598512/commits/7f3e0bb5903a15e66af3f50b74d8621cb6680de0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index b8db0523a0fc..d8c98ef21a42 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -85,7 +85,7 @@ let
   ];
 in
 mkDerivation rec {
-  version = "3.44.15";
+  version = "3.44.16";
   pname = "qgis-ltr-unwrapped";
   outputs = [ "out" ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) "man";
 
@@ -93,7 +93,7 @@ mkDerivation rec {
     owner = "qgis";
     repo = "QGIS";
     rev = "final-${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-HX9U1lAV2B0F6GsoiNcOhiTGRKhrTaLlbxBXflv8oI0=";
+    hash = "sha256-PHE7l0Phvxyzot/YXOEJIR6vqrkFs38XAqIcXQlJ9HI=";
   };
 
   passthru = {
