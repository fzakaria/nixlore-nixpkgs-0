From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gale: 1.10.0 -> 1.11.1
Date: Fri, 07 Nov 2025 03:00:25 +0000
Message-ID: <459342.patch.8b1f54c31480@nixpkgs.nixlore.dev>
In-Reply-To: <459342@nixpkgs.nixlore.dev>
References: <459342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459342/commits/8b1f54c314801e1b3256c6d4980c2619e385bd5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 9d9ae80832a5..3b5ed0e8bc95 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -21,13 +21,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gale";
-  version = "1.10.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "Kesomannen";
     repo = "gale";
     tag = finalAttrs.version;
-    hash = "sha256-SnPYuMYdoY69CWMztuDxw0ohRDU2uECNhBs46hLg+eA=";
+    hash = "sha256-b+dngnrII8hBQXsdHKdZKAwRXMdztpNUWG7G/lrvJpM=";
   };
 
   patches = [ ./fix-frontend-backend-tauri-version-mismatch.patch ];
@@ -40,8 +40,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       patches
       ;
     pnpm = pnpm_10;
-    fetcherVersion = 1;
-    hash = "sha256-ILhAhpY9a50a0KKWs5Y+G3jDyWuySHw8QcOJlYePzmc=";
+    fetcherVersion = 3;
+    hash = "sha256-IDt4sVApwI4FKKIhFOZQq4tGysDYFYuYkuY3l0mDU6A=";
   };
 
   postPatch = ''
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-tWQRYD6hMU7cvtelGryLdpfoEnUKYt7yYNwHTFZ4pLw=";
+  cargoHash = "sha256-fEOrWHkuJH/Y9gbp3wAn/dVgDwtCg3IRHcJSxok9Ub8=";
 
   nativeBuildInputs = [
     jq
