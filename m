From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viceroy: 0.22.0 -> 0.23.0
Date: Tue, 01 Dec 2026 19:25:39 +0000
Message-ID: <596227.patch.4f6784d60243@nixpkgs.nixlore.dev>
In-Reply-To: <596227@nixpkgs.nixlore.dev>
References: <596227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596227/commits/4f6784d602437ec57004957a5550fcf43159837d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastly/viceroy/compare/v0.22.0...v0.23.0
---
 pkgs/by-name/vi/viceroy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
index 43bb46482592..a393ff8da31a 100644
--- a/pkgs/by-name/vi/viceroy/package.nix
+++ b/pkgs/by-name/vi/viceroy/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "viceroy";
-  version = "0.22.0";
+  version = "0.23.0";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "fastly";
     repo = "viceroy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OhYC0otFIuntokCfDjRlOKsiN5QUL/MdW/0thjDOWIQ=";
+    hash = "sha256-hAcYeyEKLt49cUGLKc+FlKSiGe0B1NG1IyQrSsmKX6U=";
   };
 
   # build.rs compiles component adapter for wasm32-unknown-unknown from wasm_abi/adapter
@@ -29,13 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     paths = [
       (rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) pname version src;
-        hash = "sha256-/vaaIdIHby1QGEAyTRJ2a8s06lXrq7YdJO9rNhH5mco=";
+        hash = "sha256-ji5auCI8y3Iy5HWc2IlJmu6DH0AyjaBjhfLmOXjZLd4=";
       })
       (rustPlatform.fetchCargoVendor {
         pname = "${finalAttrs.pname}-adapter";
         inherit (finalAttrs) version src;
         sourceRoot = "${finalAttrs.src.name}/wasm_abi/adapter";
-        hash = "sha256-aUSdL/dGaWu/kCKdE+6VdzEE10bxRZhzINuPi13COS4=";
+        hash = "sha256-XQkQ2W1md+Ne9YZeWSIQo/k3ewDl3xwsVHXEo6GuOvg=";
       })
     ];
   };
