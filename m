From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resolvematrix: 1.4.1 -> 1.4.2
Date: Wed, 11 Nov 2026 21:34:38 +0000
Message-ID: <586913.patch.6e9ceecf5f04@nixpkgs.nixlore.dev>
In-Reply-To: <586913@nixpkgs.nixlore.dev>
References: <586913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586913/commits/6e9ceecf5f045c46a11e7a6fee2d0d4ab95d7f5b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resolvematrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resolvematrix/package.nix b/pkgs/by-name/re/resolvematrix/package.nix
index 5a2d61286747..ad597fed6181 100644
--- a/pkgs/by-name/re/resolvematrix/package.nix
+++ b/pkgs/by-name/re/resolvematrix/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "resolvematrix";
-  version = "1.4.1";
+  version = "1.4.2";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "continuwuation";
     repo = "resolvematrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JdxHy3GNOakm3k1l2l6hr95iwrH/aiWhzgpSoIIYDU8=";
+    hash = "sha256-dySZE0P0IdAvCmVzh3H/LhfhCE8kNxeSRL5G1ydERqk=";
   };
 
   buildAndTestSubdir = "cli";
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-uiW9yd6cm6F/ewT2Nytqu4X4B/KNj3Az4rr2AL417Zg=";
+    hash = "sha256-SewOK4bp58P4QW86ayF956nrfGVNJsz6DDQhXnoxVQw=";
   };
 
   meta = {
