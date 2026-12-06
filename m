From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap: 0.13.0 -> 0.13.1
Date: Sun, 06 Dec 2026 22:04:47 +0000
Message-ID: <598483.patch.25b8a6fb3457@nixpkgs.nixlore.dev>
In-Reply-To: <598483@nixpkgs.nixlore.dev>
References: <598483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598483/commits/25b8a6fb3457edf2eec5f9927f6f5e849ff02286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zigbee2mqtt-networkmap/package.nix                      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
index 55b6764c24dd..400e828c8279 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
@@ -11,18 +11,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigbee2mqtt-networkmap";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "azuwis";
     repo = "zigbee2mqtt-networkmap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b1B8M2EP+lt7H3M+8tlgVCRWX43jeOr6a2XJT+cRI18=";
+    hash = "sha256-5ZmmicbRbvUdJq0RQWm4i1RGTuX7IMyG2tOplrjIdfM=";
   };
 
   offlineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-juql9gJX3NPOR0AVXejHC0XmRWwdtemMUCDS3iKM+wA=";
+    hash = "sha256-jYSdomm0WBGvYRG3zectF1qlN/ASQmK40oEAXU3kwnQ=";
   };
 
   nativeBuildInputs = [
