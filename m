From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] resolvematrix: 1.4.0 -> 1.4.1
Date: Wed, 11 Nov 2026 21:34:37 +0000
Message-ID: <586913.patch.786d7295cc5f@nixpkgs.nixlore.dev>
In-Reply-To: <586913@nixpkgs.nixlore.dev>
References: <586913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586913/commits/786d7295cc5f6e7a0043a62e3f0e971f77ba3964
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resolvematrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resolvematrix/package.nix b/pkgs/by-name/re/resolvematrix/package.nix
index b54e8a1c6b11..5a2d61286747 100644
--- a/pkgs/by-name/re/resolvematrix/package.nix
+++ b/pkgs/by-name/re/resolvematrix/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "resolvematrix";
-  version = "1.4.0";
+  version = "1.4.1";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "continuwuation";
     repo = "resolvematrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q/qDz50RdwvMBb0tn5sXpeYLNTjGFiQtV1WoDj7n5GI=";
+    hash = "sha256-JdxHy3GNOakm3k1l2l6hr95iwrH/aiWhzgpSoIIYDU8=";
   };
 
   buildAndTestSubdir = "cli";
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-+yvcoVBynJmDcgQCQiCkj9Y1Us0OWvfoMFEdi60tLLs=";
+    hash = "sha256-uiW9yd6cm6F/ewT2Nytqu4X4B/KNj3Az4rr2AL417Zg=";
   };
 
   meta = {
