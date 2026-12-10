From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] hk: 2.14.0 -> 2.16.0
Date: Thu, 10 Dec 2026 17:37:02 +0000
Message-ID: <600436.patch.dce17f9116b9@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/dce17f9116b9b3368e897355c4f2b90627e7f8b2
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index cda74cb9a932..7d03f6dc4083 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "2.14.0";
+  version = "2.16.0";
 
   __structuredAttrs = true;
 
@@ -28,10 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fi6F6WNbEyVl89CyoLoJnnF/OfrMb3L8e6vYXvTNjSM=";
+    hash = "sha256-QLBeX3OkQmcy6UlNIjmTT6Km5x2ul9td8EabXBRnyTg=";
   };
 
-  cargoHash = "sha256-aSjZoUY1IYPfNB8RIfilGk9eLOQMsFJmRFwobixLxU4=";
+  cargoHash = "sha256-SWEms4lK/WpPgbIxJ9YlCiHu0Fdj5LCZcP2Wrsb9NUs=";
 
   nativeBuildInputs = [
     installShellFiles
