From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoose: 3.3.5 -> 3.3.6
Date: Sun, 09 Nov 2025 21:39:42 +0000
Message-ID: <460165.patch.fa8030c458a6@nixpkgs.nixlore.dev>
In-Reply-To: <460165@nixpkgs.nixlore.dev>
References: <460165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460165/commits/fa8030c458a6a6f1aa65063f96fc650885154be8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoose/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongoose/package.nix b/pkgs/by-name/mo/mongoose/package.nix
index 500a2a135357..2a226b5c7994 100644
--- a/pkgs/by-name/mo/mongoose/package.nix
+++ b/pkgs/by-name/mo/mongoose/package.nix
@@ -8,11 +8,11 @@
 }:
 
 let
-  suitesparseVersion = "7.11.0";
+  suitesparseVersion = "7.12.1";
 in
 stdenv.mkDerivation {
   pname = "mongoose";
-  version = "3.3.5";
+  version = "3.3.6";
 
   outputs = [
     "bin"
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
     tag = "v${suitesparseVersion}";
-    hash = "sha256-8CnN2P/W15GpK0nCNoRQongOrzcz5E8l9SgKksqLxd0=";
+    hash = "sha256-6EMPEH5dcNT1qtuSlzR26RhpfN7MbYJdSKcrsQ0Pzow=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +41,6 @@ stdenv.mkDerivation {
   dontUseCmakeConfigure = true;
 
   cmakeFlags = [
-    "-DBLAS_LIBRARIES=${blas}"
     "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
   ];
 
