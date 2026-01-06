From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.bluetooth-manager: 1.0.4 -> 1.0.5
Date: Tue, 06 Jan 2026 21:12:38 +0000
Message-ID: <477551.patch.d045140ff5eb@nixpkgs.nixlore.dev>
In-Reply-To: <477551@nixpkgs.nixlore.dev>
References: <477551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477551/commits/d045140ff5eb23f88b032bf49066183f451f2c55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/bluetooth-manager/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
index 80ff4e915e3a..bbfd17ead73e 100644
--- a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
+++ b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
@@ -6,13 +6,13 @@
 buildKodiAddon rec {
   pname = "bluetooth-manager";
   namespace = "script.bluetooth.man";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "wastis";
     repo = "BluetoothManager";
     tag = "v${version}";
-    hash = "sha256-KKaR7rIkflMYU6EDBEcorHQ3t7jsB4Qe6Ikg+eBblkA=";
+    hash = "sha256-hWNi2hm5FmkRPamxMSHF3WfQ+2V+qQzkkTJWuqazbAc=";
   };
 
   meta = {
