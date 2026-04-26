From: "notohh" <github@notohh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gale: 1.13.0 -> 1.13.2
Date: Sun, 26 Apr 2026 14:29:19 +0000
Message-ID: <513707.patch.dcd59fc880ba@nixpkgs.nixlore.dev>
In-Reply-To: <513707@nixpkgs.nixlore.dev>
References: <513707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513707/commits/dcd59fc880ba8cf9fec1719b6d61eb177519a42a
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 0c6b23197bfc..cb6429fb06b2 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -38,13 +38,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gale";
-  version = "1.13.0";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "Kesomannen";
     repo = "gale";
     tag = finalAttrs.version;
-    hash = "sha256-q/DBgAOFyIqhagWffJ6z+F7TXAZd7otPOGJI4oid4vM=";
+    hash = "sha256-ztR5sA4/Y7rD0ltGbbF5kW1GFIaYESsmUCZfBQ49VMU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-V8MKgicqHU9kEMTw17xeM2pzzkAlGBZJ2j4W5OEIit0=";
+  cargoHash = "sha256-W+0sCci1sy2TUqIaMQBbf6vfI8QEV9YjnT6iDDCwl7U=";
 
   nativeBuildInputs = [
     jq
