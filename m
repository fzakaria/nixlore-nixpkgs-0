From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2026.2.3.3 -> 2026.3.1.1
Date: Wed, 18 Nov 2026 11:42:20 +0000
Message-ID: <589895.patch.e8c5ec077cf6@nixpkgs.nixlore.dev>
In-Reply-To: <589895@nixpkgs.nixlore.dev>
References: <589895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589895/commits/e8c5ec077cf67e5447054f6ed26f998f787876ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 9bd3ed28dd1a..d37b1e895abb 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -101,15 +101,15 @@ let
     };
   };
   latestVersion = {
-    version = "2026.2.3.3"; # "Android Studio Rabbit 3 | 2026.2.3 Canary 3"
+    version = "2026.3.1.1"; # "Android Studio Stingray 1 | 2026.3.1 Canary 1"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-/C3RVF5Kwd9WJFmxRLbIxINOHVJ6xhgvDazZpVnjMH8=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.3/android-studio-rabbit3-canary3-linux.tar.gz";
+        sha256Hash = "sha256-5Edwc+xCQcHCRRcs1RdwpNhwpREtswAxTPsP2/984WA=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.1/android-studio-stingray1-canary1-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-bPfPEyQ2eks1scIfHhO5eAHJt4d1vqRYd6UQo1K9W1I=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.3/android-studio-rabbit3-canary3-mac_arm.dmg";
+        sha256Hash = "sha256-eFApCXKnGetLhkehdQTGui79LYRxrySPmLauBopkD8I=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.1/android-studio-stingray1-canary1-mac_arm.dmg";
       };
     };
   };
