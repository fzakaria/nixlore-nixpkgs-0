From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2025-05-22 -> 0.13.0-unstable-2025-07-28
Date: Tue, 22 Jul 2025 16:14:29 +0000
Message-ID: <427491.patch.48d595b3bba8@nixpkgs.nixlore.dev>
In-Reply-To: <427491@nixpkgs.nixlore.dev>
References: <427491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427491/commits/48d595b3bba86bc0c5e7d3bb83b5bcf31284aaef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 82d51341c9fa..4b17cc7e008e 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2025-05-22";
+  version = "0.13.0-unstable-2025-07-28";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "b1011e3fb14df7470d9b74e59042383012b199c6";
-    sha256 = "sha256-gDOGGTS0UPe0ni+zcRUz9CRhkL6hq1PXCzYC9RpqNU8=";
+    rev = "e1176e4dfb9018e712d4fa86daf41e9e762a1698";
+    sha256 = "sha256-5OO6Resb7DVDZbXBl9QAGOF8K/1fRxEd7B3jhXIKybA=";
   };
 
   sourceRoot = "${src.name}/klippy";
