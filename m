From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] urdfdom: remove with lib
Date: Sun, 31 Aug 2025 05:57:12 +0000
Message-ID: <438811.patch.94e1899761d1@nixpkgs.nixlore.dev>
In-Reply-To: <438811@nixpkgs.nixlore.dev>
References: <438811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438811/commits/94e1899761d102707adc39deeabc5d165a7f6b5c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urdfdom/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ur/urdfdom/package.nix b/pkgs/by-name/ur/urdfdom/package.nix
index d6ac13964164..a3d7823ce323 100644
--- a/pkgs/by-name/ur/urdfdom/package.nix
+++ b/pkgs/by-name/ur/urdfdom/package.nix
@@ -37,11 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildInputs = [ urdfdom-headers ];
 
-  meta = with lib; {
+  meta = {
     description = "Provides core data structures and a simple XML parser for populating the class data structures from an URDF file";
     homepage = "https://github.com/ros/urdfdom";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ lopsided98 ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ lopsided98 ];
+    platforms = lib.platforms.all;
   };
 })
