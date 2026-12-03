From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ch341eeprom: 0-unstable-2024-05-06 -> 0-unstable-2026-12-02
Date: Thu, 03 Dec 2026 18:26:21 +0000
Message-ID: <597162.patch.7c2290bb5e51@nixpkgs.nixlore.dev>
In-Reply-To: <597162@nixpkgs.nixlore.dev>
References: <597162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597162/commits/7c2290bb5e5146dd787958fa312dbf83cb55551f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/ch341eeprom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/ch341eeprom/package.nix b/pkgs/by-name/ch/ch341eeprom/package.nix
index de29004aeaf0..8a8c966d7783 100644
--- a/pkgs/by-name/ch/ch341eeprom/package.nix
+++ b/pkgs/by-name/ch/ch341eeprom/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "ch341eeprom";
-  version = "0-unstable-2024-05-06";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "command-tab";
     repo = "ch341eeprom";
-    rev = "7cffbef7552d93162bd90cae836a45e94acb93fb";
-    hash = "sha256-8pvQ2hBP3Rf8+MWsmMY53BghFiC5/b9k8vUjU2K6Ib4=";
+    rev = "68246fc974fbcf37cf93d1709f4f150d107a00e2";
+    hash = "sha256-cNCclPDSyySJHgZqZBXS4Jo6g2x/9y/VjQUKeIm/Uag=";
   };
 
   buildInputs = [ libusb1 ];
