From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qmlbox2d: 0-unstable-2024-04-15 -> 0-unstable-2025-09-30
Date: Wed, 08 Oct 2025 10:01:07 +0000
Message-ID: <449844.patch.27bac6a17a4c@nixpkgs.nixlore.dev>
In-Reply-To: <449844@nixpkgs.nixlore.dev>
References: <449844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449844/commits/27bac6a17a4c7d365705404dc98b55068003f417
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qmlbox2d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qmlbox2d/default.nix b/pkgs/development/libraries/qmlbox2d/default.nix
index 2a8ca5de0c37..70526adaeb30 100644
--- a/pkgs/development/libraries/qmlbox2d/default.nix
+++ b/pkgs/development/libraries/qmlbox2d/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "qml-box2d";
-  version = "0-unstable-2024-04-15";
+  version = "0-unstable-2025-09-30";
 
   src = fetchFromGitHub {
     owner = "qml-box2d";
     repo = "qml-box2d";
-    rev = "3a85439726d1ac4d082308feba45f23859ba71e0";
-    hash = "sha256-lTgzPJWSwNfPRj5Lc63C69o4ILuyhVRLvltTo5E7yq0=";
+    rev = "e3674e0fe030c406a1d915e47eab760624fffa55";
+    hash = "sha256-kxDSPO2ifffJng9rKgEwdKRoP6alnYWwItbvE1t4Hbo=";
   };
 
   dontWrapQtApps = true;
