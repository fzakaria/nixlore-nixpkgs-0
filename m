From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2026.3.1.1 -> 2026.3.1.4
Date: Sun, 29 Nov 2026 21:49:36 +0000
Message-ID: <595244.patch.713608c96cb1@nixpkgs.nixlore.dev>
In-Reply-To: <595244@nixpkgs.nixlore.dev>
References: <595244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595244/commits/713608c96cb12b7dede0658917ca34f73a37a415
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 5ec2943266c7..42ab244e31df 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -101,15 +101,15 @@ let
     };
   };
   latestVersion = {
-    version = "2026.3.1.1"; # "Android Studio Stingray 1 | 2026.3.1 Canary 1"
+    version = "2026.3.1.4"; # "Android Studio Stingray 1 | 2026.3.1 Canary 4"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-5Edwc+xCQcHCRRcs1RdwpNhwpREtswAxTPsP2/984WA=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.1/android-studio-stingray1-canary1-linux.tar.gz";
+        sha256Hash = "sha256-MkcKH8rvc5BrCbae6RtEbyFpw1rXmpJcoTCrIgG0Mio=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.4/android-studio-stingray1-canary4-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-eFApCXKnGetLhkehdQTGui79LYRxrySPmLauBopkD8I=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.1/android-studio-stingray1-canary1-mac_arm.dmg";
+        sha256Hash = "sha256-W8AtVLsdTDPswgn+G4r0McHhos2QD8OnMqdqPqov4Y4=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.4/android-studio-stingray1-canary4-mac_arm.dmg";
       };
     };
   };
