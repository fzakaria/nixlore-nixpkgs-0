From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.beta: 2026.2.2.7 -> 2026.2.3.4
Date: Fri, 20 Nov 2026 02:01:55 +0000
Message-ID: <590705.patch.78298fde26d0@nixpkgs.nixlore.dev>
In-Reply-To: <590705@nixpkgs.nixlore.dev>
References: <590705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590705/commits/78298fde26d058ff72982db1850e0b9a6f1d8bb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index d37b1e895abb..b5bcafd11f9a 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -88,15 +88,15 @@ let
     };
   };
   betaVersion = {
-    version = "2026.2.2.7"; # "Android Studio Rabbit 2 | 2026.2.2 RC 2"
+    version = "2026.2.3.4"; # "Android Studio Rabbit 3 | 2026.2.3 RC 1"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-DRwN9h4bMlxiQ68B7//FxWGEmsRGjBQXusmWnPakrG4=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.2.7/android-studio-rabbit2-rc2-linux.tar.gz";
+        sha256Hash = "sha256-bnF7oZnVJ5eBURo5lU6AKWMS2OG9sqolpi8KLEDzD1g=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.4/android-studio-rabbit3-rc1-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-pUimObRriMmlPqX/Vkl3ZdD25MYgvat9CVKEXqQ98yE=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.2.7/android-studio-rabbit2-rc2-mac_arm.dmg";
+        sha256Hash = "sha256-AC4TUcx8PB1U1iJhxQvuVU+U+ISbFfrp/pu8ZVv7lbA=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.4/android-studio-rabbit3-rc1-mac_arm.dmg";
       };
     };
   };
