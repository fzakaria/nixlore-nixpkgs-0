From: "spacedough" <89592395+spacedough@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogebra: 5-0-785-0 -> 5-4-938-0
Date: Mon, 07 Dec 2026 23:33:25 +0000
Message-ID: <599002.patch.2eb951560e30@nixpkgs.nixlore.dev>
In-Reply-To: <599002@nixpkgs.nixlore.dev>
References: <599002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599002/commits/2eb951560e30e6928d66ec04d42b8e2c04be76a3
X-GitHub-Login: spacedough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 5.0 desktop branch has had no new builds since September 2023. The
actively maintained desktop line is now 5.4, and it keeps the same
`geogebra/` layout that this package wraps, so no packaging changes are
needed.

The macOS asset also dropped its `-x64` suffix in this line. The
web.archive.org fallbacks are refreshed rather than dropped, because
download.geogebra.org keeps only the last four builds; both new snapshots
were verified to return the complete files.

Download directory: https://download.geogebra.org/installers/5.4/

Assisted-by: opencode (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/ge/geogebra/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index 30e47e5149f9..c8da56acbc24 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -12,7 +12,7 @@
 }:
 let
   pname = "geogebra";
-  version = "5-0-785-0";
+  version = "5-4-938-0";
 
   srcIcon = fetchurl {
     url = "https://web.archive.org/web/20200227000442if_/https://static.geogebra.org/images/geogebra-logo.svg";
@@ -75,10 +75,10 @@ let
 
     src = fetchurl {
       urls = [
-        "https://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2"
-        "https://web.archive.org/web/20230627211902/https://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2"
+        "https://download.geogebra.org/installers/5.4/GeoGebra-Linux-Portable-${version}.tar.bz2"
+        "https://web.archive.org/web/20261207235741/https://download.geogebra.org/installers/5.4/GeoGebra-Linux-Portable-${version}.tar.bz2"
       ];
-      hash = "sha256-cL4ERKZpE9Y6IdOjvYiX3nIIW3E2qoqkpMyTszvFseM=";
+      hash = "sha256-nwqIs41anLIDMpYnORySIijZLWiadbzXmWb7um7Qy2I=";
     };
 
     nativeBuildInputs = [ makeWrapper ];
@@ -115,10 +115,10 @@ let
 
     src = fetchurl {
       urls = [
-        "https://download.geogebra.org/installers/5.0/GeoGebra-MacOS-Installer-withJava-${version}-x64.zip"
-        "https://web.archive.org/web/20230627211427/https://download.geogebra.org/installers/5.0/GeoGebra-MacOS-Installer-withJava-${version}-x64.zip"
+        "https://download.geogebra.org/installers/5.4/GeoGebra-MacOS-Installer-withJava-${version}.zip"
+        "https://web.archive.org/web/20261207235932/https://download.geogebra.org/installers/5.4/GeoGebra-MacOS-Installer-withJava-${version}.zip"
       ];
-      hash = "sha256-KHjNH8c3/aMJ5CcwCwW9z0QRxJwqYU5I610zpMMruBQ=";
+      hash = "sha256-6y/9edpgVnSW8XBnyVQoAeBKQnsR1J0vltGBXy2dD1w=";
     };
 
     dontUnpack = true;
