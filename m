From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis: 3.44.6 -> 3.44.7
Date: Thu, 29 Jan 2026 22:05:37 +0000
Message-ID: <485156.patch.71c144048279@nixpkgs.nixlore.dev>
In-Reply-To: <485156@nixpkgs.nixlore.dev>
References: <485156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485156/commits/71c1440482795a9098de2f492793b913ea03abce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 33b9068361b4..37f6a659b13d 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -81,7 +81,7 @@ let
   ];
 in
 mkDerivation rec {
-  version = "3.44.6";
+  version = "3.44.7";
   pname = "qgis-unwrapped";
   outputs = [
     "out"
@@ -92,7 +92,7 @@ mkDerivation rec {
     owner = "qgis";
     repo = "QGIS";
     rev = "final-${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-gC7luJpGSrKHRmgOetrLDE8zegbE/4QjM+aHaew5pGM=";
+    hash = "sha256-ewYTl6tR1K7Q/AMA3BDlcSaj4mN3yt+1Kfa4a1JSXL0=";
   };
 
   passthru = {
