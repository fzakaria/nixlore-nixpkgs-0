From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] dsremote: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:43 +0000
Message-ID: <528188.patch.6a7b97eec887@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/6a7b97eec887ace49db64c2ec52112c0b3a13826
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsremote/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ds/dsremote/package.nix b/pkgs/by-name/ds/dsremote/package.nix
index 1ccf68f1c3d1..0ddc9f635048 100644
--- a/pkgs/by-name/ds/dsremote/package.nix
+++ b/pkgs/by-name/ds/dsremote/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  libsForQt5,
+  qt5,
 }:
 stdenv.mkDerivation {
   pname = "dsremote";
@@ -16,9 +16,9 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.qt5.wrapQtAppsHook
-    libsForQt5.qt5.qtbase
+    qt5.qmake
+    qt5.wrapQtAppsHook
+    qt5.qtbase
   ];
 
   hardeningDisable = [ "fortify" ];
