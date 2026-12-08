From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingfisher: 2.20.0 -> 2.22.0
Date: Tue, 08 Dec 2026 07:05:29 +0000
Message-ID: <599094.patch.7b6a21c3c08a@nixpkgs.nixlore.dev>
In-Reply-To: <599094@nixpkgs.nixlore.dev>
References: <599094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599094/commits/7b6a21c3c08a23017926cae7b81928a1f6547c33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingfisher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index 2011619386b8..a4b9d6a3232a 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kingfisher";
-  version = "2.20.0";
+  version = "2.22.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mongodb";
     repo = "kingfisher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sBca2OB/1hRKjvUxhvuTX1efH4H4r7NMZAli3H/tNrE=";
+    hash = "sha256-F4M/6CyOJBz5FIuYDEDVryE8nkgrxWpFbwPYG7rNrQs=";
   };
 
-  cargoHash = "sha256-A3hyLCvc4d2Gi3E3kWnpqJXQTsSQSxAaei81RLMJo0g=";
+  cargoHash = "sha256-gZfOaZrBuVsyu7YaSxdbn2VrgEPQBbgCGAqcU7POgAQ=";
 
   nativeBuildInputs = [
     cmake
