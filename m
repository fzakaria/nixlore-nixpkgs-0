From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] droidcam: 2.1.7 -> 2.2.0
Date: Tue, 01 Dec 2026 06:59:32 +0000
Message-ID: <595981.patch.3641b6f53771@nixpkgs.nixlore.dev>
In-Reply-To: <595981@nixpkgs.nixlore.dev>
References: <595981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595981/commits/3641b6f537711f3ec7f309c5a1c9df20bb8615e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/droidcam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/droidcam/package.nix b/pkgs/by-name/dr/droidcam/package.nix
index 31556332087f..d0b2f566e1cb 100644
--- a/pkgs/by-name/dr/droidcam/package.nix
+++ b/pkgs/by-name/dr/droidcam/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam";
-  version = "2.1.7";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-linux-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W9C6OPv/6KbIINPpSix3XM2rUnaFAcQTucBdZ40Mbx4=";
+    hash = "sha256-vR4DLsdgicZWoBf3mjfwKOiyeFu2LCVtOGnON3nuIhs=";
   };
 
   nativeBuildInputs = [
