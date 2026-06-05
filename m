From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] wpsoffice: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:51 +0000
Message-ID: <528188.patch.ded692b17ed5@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/ded692b17ed50a235b855490274890bb56abbc54
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpsoffice/package.nix b/pkgs/by-name/wp/wpsoffice/package.nix
index 09194f9491e7..84be82641de5 100644
--- a/pkgs/by-name/wp/wpsoffice/package.nix
+++ b/pkgs/by-name/wp/wpsoffice/package.nix
@@ -19,7 +19,7 @@
   pango,
   runCommandLocal,
   curl,
-  libsForQt5,
+  qt5,
   coreutils,
   cacert,
   libjpeg,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     libtiff
     udev
     gtk3
-    libsForQt5.qt5.qtbase
+    qt5.qtbase
     libxdamage
     libxtst
     libxv
