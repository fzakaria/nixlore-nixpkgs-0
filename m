From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libimagequant: 4.3.4 -> 4.4.0
Date: Thu, 17 Jul 2025 05:31:45 +0000
Message-ID: <425998.patch.5acfbdaa66fd@nixpkgs.nixlore.dev>
In-Reply-To: <425998@nixpkgs.nixlore.dev>
References: <425998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425998/commits/5acfbdaa66fddbb7e50f09322c7f0cf84d34c17b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/ImageOptim/libimagequant/compare/4.3.4...4.4.0
---
 pkgs/by-name/li/libimagequant/Cargo.lock  | 4 ++--
 pkgs/by-name/li/libimagequant/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libimagequant/Cargo.lock b/pkgs/by-name/li/libimagequant/Cargo.lock
index ff75c4e1d8ed..eaed4b693bfe 100644
--- a/pkgs/by-name/li/libimagequant/Cargo.lock
+++ b/pkgs/by-name/li/libimagequant/Cargo.lock
@@ -101,7 +101,7 @@ dependencies = [
 
 [[package]]
 name = "imagequant"
-version = "4.3.4"
+version = "4.4.0"
 dependencies = [
  "arrayvec",
  "lodepng",
@@ -113,7 +113,7 @@ dependencies = [
 
 [[package]]
 name = "imagequant-sys"
-version = "4.0.4"
+version = "4.1.0"
 dependencies = [
  "bitflags",
  "imagequant",
diff --git a/pkgs/by-name/li/libimagequant/package.nix b/pkgs/by-name/li/libimagequant/package.nix
index b9a4acaf44fe..10be02e685e6 100644
--- a/pkgs/by-name/li/libimagequant/package.nix
+++ b/pkgs/by-name/li/libimagequant/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "libimagequant";
-  version = "4.3.4";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "ImageOptim";
     repo = "libimagequant";
     rev = version;
-    hash = "sha256-2P8FiRfOuCHxJrB+rnDDOFsrFjPv5GMBK/5sq7eb32w=";
+    hash = "sha256-c9j0wVwTWtNrPy9UUsc0Gxbe6lP82C3DMXe+k/ZBYEw=";
   };
 
   cargoLock = {
