From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] urdfdom-headers: remove with lib
Date: Sun, 31 Aug 2025 05:57:09 +0000
Message-ID: <438811.patch.22faea48d3cc@nixpkgs.nixlore.dev>
In-Reply-To: <438811@nixpkgs.nixlore.dev>
References: <438811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438811/commits/22faea48d3ccd94c32191967905acd20cad3b75c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urdfdom-headers/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ur/urdfdom-headers/package.nix b/pkgs/by-name/ur/urdfdom-headers/package.nix
index 42b0f0ec0b1f..522c9fcc9044 100644
--- a/pkgs/by-name/ur/urdfdom-headers/package.nix
+++ b/pkgs/by-name/ur/urdfdom-headers/package.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     validatePkgConfig
   ];
 
-  meta = with lib; {
+  meta = {
     description = "URDF (U-Robot Description Format) headers provides core data structure headers for URDF";
     homepage = "https://github.com/ros/urdfdom_headers";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ lopsided98 ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ lopsided98 ];
+    platforms = lib.platforms.all;
   };
 })
