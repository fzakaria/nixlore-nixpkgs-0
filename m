From: "nanoyaki" <contact@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpantom-lsp: 0.11.1 -> 1.1.0
Date: Sun, 29 Nov 2026 17:38:47 +0000
Message-ID: <595145.patch.0566b7656db6@nixpkgs.nixlore.dev>
In-Reply-To: <595145@nixpkgs.nixlore.dev>
References: <595145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595145/commits/0566b7656db6c84333a046b80aa7895a69684221
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a6c04c8a63c20c1ceec8bfea99354f02c10c04a)
---
 pkgs/by-name/ph/phpantom-lsp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
index bdb6ba1ac905..f5f31baf4b26 100644
--- a/pkgs/by-name/ph/phpantom-lsp/package.nix
+++ b/pkgs/by-name/ph/phpantom-lsp/package.nix
@@ -12,13 +12,13 @@ let
   stubsSrc = fetchFromGitHub {
     owner = "JetBrains";
     repo = "phpstorm-stubs";
-    rev = "5f68c1021badebe34119fb8fa10ba7cc25de6c0c";
-    hash = "sha256-GQW+N5FrWKf6PpLyhJ6Gywbe1lESwW/rxiv2ESNdH1s=";
+    rev = "2049ca3cfa1feabf52db074108fe776a5713cf02";
+    hash = "sha256-6mPZjMg0NBB55MUIbJIPGVIZCdiDQO79/MEiIzJDH24=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "phpantom-lsp";
-  version = "0.11.1";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "PHPantom-dev";
     repo = "phpantom_lsp";
     tag = finalAttrs.version;
-    hash = "sha256-OTMe7T/TK9lpQGXPQA8VIfZ+SA6/7T/2WBdwym3A+0E=";
+    hash = "sha256-YP+tkWJwuacDz3K0cLviWMIuUjmt1FHOdYda39wYa3I=";
   };
 
   postPatch = ''
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       > stubs/jetbrains/phpstorm-stubs/.commit
   '';
 
-  cargoHash = "sha256-PH2Q38v2eX51jwHjGEObbaiJKZdv4qf/8eup0d97Iis=";
+  cargoHash = "sha256-19HR5WlN9AMSZ90QRuCfo9NZMSyZzYao+cAhR0crTtM=";
 
   nativeBuildInputs = [ pkg-config ];
 
