From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] sc2-headless: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:17 +0000
Message-ID: <568021.patch.3ae5697810e2@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/3ae5697810e25cdc11c019010bd923e95deb9f84
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc2-headless/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sc2-headless/package.nix b/pkgs/by-name/sc/sc2-headless/package.nix
index cd067cec8e26..e5292f115bce 100644
--- a/pkgs/by-name/sc/sc2-headless/package.nix
+++ b/pkgs/by-name/sc/sc2-headless/package.nix
@@ -64,7 +64,8 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     description = "Starcraft II headless linux client for machine learning research";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "starcraft2";
       fullName = "BLIZZARD® STARCRAFT® II AI AND MACHINE LEARNING LICENSE";
       url = "https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html";
       free = false;
