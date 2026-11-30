From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.beta: 2026.2.3.4 -> 2026.2.3.5
Date: Mon, 30 Nov 2026 20:13:39 +0000
Message-ID: <595772.patch.5ce66146f0cd@nixpkgs.nixlore.dev>
In-Reply-To: <595772@nixpkgs.nixlore.dev>
References: <595772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595772/commits/5ce66146f0cdc133a860c9b8d36f18a5c0614f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 42ab244e31df..b0645238bd0e 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -88,15 +88,15 @@ let
     };
   };
   betaVersion = {
-    version = "2026.2.3.4"; # "Android Studio Rabbit 3 | 2026.2.3 RC 1"
+    version = "2026.2.3.5"; # "Android Studio Rabbit 3 | 2026.2.3 RC 2"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-bnF7oZnVJ5eBURo5lU6AKWMS2OG9sqolpi8KLEDzD1g=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.4/android-studio-rabbit3-rc1-linux.tar.gz";
+        sha256Hash = "sha256-dT2pCxfDny6QYmBbbdnPyM6XFy2yk9KLjEtxFEt2PwE=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.5/android-studio-rabbit3-rc2-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-AC4TUcx8PB1U1iJhxQvuVU+U+ISbFfrp/pu8ZVv7lbA=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.4/android-studio-rabbit3-rc1-mac_arm.dmg";
+        sha256Hash = "sha256-mMlbvKvTPRYBdHdTFL7My3u+YMlk54u78WRQvWEmWSQ=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.5/android-studio-rabbit3-rc2-mac_arm.dmg";
       };
     };
   };
