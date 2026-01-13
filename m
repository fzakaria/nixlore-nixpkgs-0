From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/top-level/pkg-config/pkg-config-data.json: remove references to the xorg namespace
Date: Tue, 13 Jan 2026 15:38:55 +0000
Message-ID: <479724.patch.ced563782607@nixpkgs.nixlore.dev>
In-Reply-To: <479724@nixpkgs.nixlore.dev>
References: <479724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479724/commits/ced56378260765b996b8fae79ba736d685b2fbee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../top-level/pkg-config/pkg-config-data.json | 39 +++++++------------
 1 file changed, 13 insertions(+), 26 deletions(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index a38da975f623..cde30a93938c 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -817,20 +817,17 @@
     },
     "x11": {
       "attrPath": [
-        "xorg",
-        "libX11"
+        "libx11"
       ]
     },
     "xau": {
       "attrPath": [
-        "xorg",
-        "libXau"
+        "libxau"
       ]
     },
     "xcursor": {
       "attrPath": [
-        "xorg",
-        "libXcursor"
+        "libxcursor"
       ]
     },
     "xerces-c": {
@@ -840,26 +837,22 @@
     },
     "xext": {
       "attrPath": [
-        "xorg",
-        "libXext"
+        "libxext"
       ]
     },
     "xft": {
       "attrPath": [
-        "xorg",
-        "libXft"
+        "libxft"
       ]
     },
     "xi": {
       "attrPath": [
-        "xorg",
-        "libXi"
+        "libxi"
       ]
     },
     "xinerama": {
       "attrPath": [
-        "xorg",
-        "libXinerama"
+        "libxinerama"
       ]
     },
     "xkbcommon": {
@@ -869,38 +862,32 @@
     },
     "xpm": {
       "attrPath": [
-        "xorg",
-        "libXpm"
+        "libxpm"
       ]
     },
     "xrandr": {
       "attrPath": [
-        "xorg",
-        "libXrandr"
+        "libxrandr"
       ]
     },
     "xrender": {
       "attrPath": [
-        "xorg",
-        "libXrender"
+        "libxrender"
       ]
     },
     "xscrnsaver": {
       "attrPath": [
-        "xorg",
-        "libXScrnSaver"
+        "libxscrnsaver"
       ]
     },
     "xtst": {
       "attrPath": [
-        "xorg",
-        "libXtst"
+        "libxtst"
       ]
     },
     "xxf86vm": {
       "attrPath": [
-        "xorg",
-        "libXxf86vm"
+        "libxxf86vm"
       ]
     },
     "yaml-0.1": {
