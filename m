From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: 2.3.6 -> 2.3.7
Date: Sun, 29 Nov 2026 20:58:28 +0000
Message-ID: <595219.patch.639845416c53@nixpkgs.nixlore.dev>
In-Reply-To: <595219@nixpkgs.nixlore.dev>
References: <595219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595219/commits/639845416c53649ce5c381cec0eccfc0be853374
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11816f1bf32014fc01ecf93bc452014b3f3570ee)
---
 pkgs/by-name/ph/phpstan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 608f3fbacc52..325b1fdd8f73 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phpstan";
-  version = "2.3.6";
+  version = "2.3.7";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan";
     tag = finalAttrs.version;
-    hash = "sha256-9ewU9PfMPxcZo34hvtzOIfrNoWuQ/InDylvH/r6B3xk=";
+    hash = "sha256-M712uI008BoZda2hs7nUzk8ux68U5cdBY1d1Oz6g2C4=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "phpstan";
       repo = "turbo-ext";
       tag = finalAttrs.version;
-      hash = "sha256-uTLP2GcVSw7yJh1hwkf9qJ0DB/D3p1xDY9F+6HUJmbY=";
+      hash = "sha256-tYVPcCJU1a+0ZpYT7HWRtXWTnKn5msEr7Tbky33HGfE=";
     };
 
     turbo = php.buildPecl {
