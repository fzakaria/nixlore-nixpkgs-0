From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2026.2.2.8 -> 2026.2.2.9
Date: Sat, 14 Nov 2026 09:26:52 +0000
Message-ID: <588042.patch.88a659f48a2b@nixpkgs.nixlore.dev>
In-Reply-To: <588042@nixpkgs.nixlore.dev>
References: <588042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588042/commits/88a659f48a2b21b1e018d6af0a1915f7194c5bfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 3d39942e7330..9bd3ed28dd1a 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -75,15 +75,15 @@ let
         }
     );
   stableVersion = {
-    version = "2026.2.2.8"; # "Android Studio Rabbit 2 | 2026.2.2"
+    version = "2026.2.2.9"; # "Android Studio Rabbit 2 | 2026.2.2 Patch 1"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-tH/cwHAwGWGKev1a0YIsr8XeZr7ZhGQL4pd6D9tTgwQ=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.2.8/android-studio-rabbit2-linux.tar.gz";
+        sha256Hash = "sha256-Eey/Dm3A8EoTU/eX5FvyOaP/GoIiFTmxuM3X6rDY2Oo=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.2.9/android-studio-rabbit2-patch1-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-oNBnKwYRnNMEhnwVfCUklog2Je+6oh3uLYY3h5wydxM=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.2.8/android-studio-rabbit2-mac_arm.dmg";
+        sha256Hash = "sha256-BrefyPGPgMk/6gCNB4zhO38KXpeOPmFfasr/oK9cam0=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.2.9/android-studio-rabbit2-patch1-mac_arm.dmg";
       };
     };
   };
