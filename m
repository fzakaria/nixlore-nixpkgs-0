From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] pure-maps: drop kirigami2 dependency
Date: Sun, 26 Apr 2026 12:57:05 +0000
Message-ID: <513691.patch.c6da58f2b341@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/c6da58f2b341c051bcefbac1aff2dab32db52f02
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pure-maps/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pure-maps/default.nix b/pkgs/applications/misc/pure-maps/default.nix
index 1c1f5719f37c..9903c2433c47 100644
--- a/pkgs/applications/misc/pure-maps/default.nix
+++ b/pkgs/applications/misc/pure-maps/default.nix
@@ -5,7 +5,6 @@
   cmake,
   qttools,
   wrapQtAppsHook,
-  kirigami2,
   qtquickcontrols2,
   qtlocation,
   qtsensors,
@@ -37,7 +36,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    kirigami2
     qtquickcontrols2
     qtlocation
     qtsensors
@@ -47,7 +45,7 @@ stdenv.mkDerivation rec {
     s2geometry
   ];
 
-  cmakeFlags = [ "-DFLAVOR=kirigami" ];
+  cmakeFlags = [ "-DFLAVOR=qtcontrols" ];
 
   pythonPath = with python3.pkgs; [ gpxpy ];
 
