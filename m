From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradle_8: 8.14.6 -> 8.14.7
Date: Wed, 11 Nov 2026 14:20:25 +0000
Message-ID: <586742.patch.8366a59625d5@nixpkgs.nixlore.dev>
In-Reply-To: <586742@nixpkgs.nixlore.dev>
References: <586742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586742/commits/8366a59625d51d9eb0a739b871c5cfb20910fec3
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 2e1a561cec24..51be330deeee 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -404,8 +404,8 @@ rec {
       if stdenv.hostPlatform.isRiscV64 then gradle-native-platform-m29 else null;
   };
   gradle_8 = mkGradle {
-    version = "8.14.6";
-    hash = "sha256-eYjtBxsqB5AOLscV/KFcarcrzm20M68wH6f6fpQHvSQ=";
+    version = "8.14.7";
+    hash = "sha256-kDv8S8diIyMSQFTBD1CSRiEqGQKUi9rybDecyoc16FY=";
     defaultJava = jdk21;
     updateScriptMajorVersion = "8";
     extraNativePlatformJars = if stdenv.hostPlatform.isRiscV64 then gradle-native-platform else null;
