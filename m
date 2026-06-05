From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] magicq: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:39 +0000
Message-ID: <528188.patch.0c310ad8a722@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/0c310ad8a722a93fa59243e8b9a170139d18213d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magicq/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
index f345f67f38c1..3c69572c5c15 100644
--- a/pkgs/by-name/ma/magicq/package.nix
+++ b/pkgs/by-name/ma/magicq/package.nix
@@ -12,7 +12,6 @@
   libGLU,
   libarchive,
   libgcc,
-  libsForQt5,
   qt5,
   libusb-compat-0_1,
   libusb1,
@@ -45,8 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libarchive
     libgcc
-    libsForQt5.qt5.qtbase
-    libsForQt5.qt5.qtmultimedia
+    qt5.qtbase
+    qt5.qtmultimedia
     qt5.qtbase
     libusb-compat-0_1
     libusb1
