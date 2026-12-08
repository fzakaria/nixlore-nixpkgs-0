From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: 0.10.2 -> 0.10.3
Date: Tue, 08 Dec 2026 00:43:05 +0000
Message-ID: <599035.patch.0eadf7d35509@nixpkgs.nixlore.dev>
In-Reply-To: <599035@nixpkgs.nixlore.dev>
References: <599035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599035/commits/0eadf7d355098ccd99598e41bbcd14995d46540a
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ha/handy/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index 499b284e8def..f9bc596727bd 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -62,7 +62,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "handy";
-  version = "0.10.2";
+  version = "0.10.3";
 
   __structuredAttrs = true;
 
@@ -70,11 +70,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cjpais";
     repo = "Handy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yvbCDA6pjN8y+Ft8HpZxR180aigTHVuZfUbIEWGMsLo=";
+    hash = "sha256-Hlnymm5vCDyPA4yjsqugKKiAr6SD4Gb1gOR2eSL/EqE=";
   };
 
   cargoRoot = "src-tauri";
-  cargoHash = "sha256-5m9KEYBRbZlpt/d+/WXHSnygnnEtpiymEjdLAjc33RQ=";
+  cargoHash = "sha256-pSE/ztZHmLCgALseRv4VKwX4x4tnudqjsRRKp1kZ7Cs=";
 
   nativeInstallInputs = [ jq ];
 
@@ -275,9 +275,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       outputHash =
         {
-          "x86_64-linux" = "sha256-2RCuoJpQeg3JN4JqlKvzO4KMz6n7rNXnsb9IyWt9law=";
-          "aarch64-linux" = "sha256-HY3VLb3jt6OwPe8Cai7udn9qb1U6XoSxM/cenALEykk=";
-          "aarch64-darwin" = "sha256-p1a02DsBfFzmwjq8GYaU4Z2IpbzLtkDOzLnrUk++KSw=";
+          "x86_64-linux" = "sha256-pjN/OYAM+k7DwsjD1j9hmoYjOetEcIrWv5VO+vmM0kE=";
+          "aarch64-linux" = "sha256-VpxUbORUuqKCUGM1sg3Qb3sNo7GZEcRX93W1Vl23sK0=";
+          "aarch64-darwin" = "sha256-i6d2ta8ybXXgdbQc8WPihrnjguJ7CdAuICJlHNQIiMA=";
         }
         .${stdenv.hostPlatform.system};
 
