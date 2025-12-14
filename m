From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] android-backup-extractor: 0-unstable-2025-01-15 -> 0-unstable-2025-10-27
Date: Sun, 14 Dec 2025 03:01:15 +0000
Message-ID: <470595.patch.fe4e3de9d2b6@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/fe4e3de9d2b6afcf2bc4828322e79455bc76b1a4
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-backup-extractor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-backup-extractor/package.nix b/pkgs/by-name/an/android-backup-extractor/package.nix
index 4a3f1873c12c..c656777b25b2 100644
--- a/pkgs/by-name/an/android-backup-extractor/package.nix
+++ b/pkgs/by-name/an/android-backup-extractor/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "android-backup-extractor";
-  version = "0-unstable-2025-01-15";
+  version = "0-unstable-2025-10-27";
 
   src = fetchurl {
-    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/latest/abe-62310d4.jar";
-    hash = "sha256-KY85I8OJCH7z6U6y9UbelFb3rvBVCid+AjJcucNGLdA=";
+    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/latest/abe-540a57d.jar";
+    hash = "sha256-7RAJLOZJ8/TXN7boS0w1t4r/wHu/RwN3/N6HGmTMfhM=";
   };
 
   dontUnpack = true;
