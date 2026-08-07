From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] gst_all_1.icamerasrc-ipu6epmtl: fix version date
Date: Fri, 07 Aug 2026 01:26:43 +0000
Message-ID: <550063.patch.7309744ef64f@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/7309744ef64f2d5554c3eb04a91dfad3863e2e8d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/icamerasrc/commit/refs/tags/20251226_1140_191_PTL_PV_IoT was made at 2025-09-26
---
 pkgs/development/libraries/gstreamer/icamerasrc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
index 9bd3f34d49da..e77d5de29790 100644
--- a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
+++ b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "icamerasrc-${ipu6-camera-hal.ipuVersion}";
-  version = "unstable-2025-12-26";
+  version = "unstable-2025-09-26";
 
   src = fetchFromGitHub {
     owner = "intel";
