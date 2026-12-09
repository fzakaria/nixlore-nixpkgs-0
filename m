From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2026.3.1.4 -> 2026.3.1.5
Date: Wed, 09 Dec 2026 20:39:29 +0000
Message-ID: <600010.patch.dcfc0a732ee7@nixpkgs.nixlore.dev>
In-Reply-To: <600010@nixpkgs.nixlore.dev>
References: <600010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600010/commits/dcfc0a732ee7871eff58e3a38e32abf55d4a7d3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index b0645238bd0e..03632be96d8a 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -101,15 +101,15 @@ let
     };
   };
   latestVersion = {
-    version = "2026.3.1.4"; # "Android Studio Stingray 1 | 2026.3.1 Canary 4"
+    version = "2026.3.1.5"; # "Android Studio Stingray 1 | 2026.3.1 Canary 5"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-MkcKH8rvc5BrCbae6RtEbyFpw1rXmpJcoTCrIgG0Mio=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.4/android-studio-stingray1-canary4-linux.tar.gz";
+        sha256Hash = "sha256-3cvTbU4yWIwLIENnKMvcquxtaZGZ3QfqUzWKzhW62hs=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.5/android-studio-stingray1-canary5-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-W8AtVLsdTDPswgn+G4r0McHhos2QD8OnMqdqPqov4Y4=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.4/android-studio-stingray1-canary4-mac_arm.dmg";
+        sha256Hash = "sha256-Pvwaa96lQAoUSDZu9fbQVuuIxn4wmWHrWuvWo8jOZbM=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.5/android-studio-stingray1-canary5-mac_arm.dmg";
       };
     };
   };
