From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoose: 3.3.4 -> 3.3.5
Date: Sat, 02 Aug 2025 21:28:49 +0000
Message-ID: <430481.patch.e693a305fbee@nixpkgs.nixlore.dev>
In-Reply-To: <430481@nixpkgs.nixlore.dev>
References: <430481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430481/commits/e693a305fbeeadda005ccb8e18ca50bbd58d4c46
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoose/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongoose/package.nix b/pkgs/by-name/mo/mongoose/package.nix
index d522cda6186d..500a2a135357 100644
--- a/pkgs/by-name/mo/mongoose/package.nix
+++ b/pkgs/by-name/mo/mongoose/package.nix
@@ -8,11 +8,11 @@
 }:
 
 let
-  suitesparseVersion = "7.8.3";
+  suitesparseVersion = "7.11.0";
 in
 stdenv.mkDerivation {
   pname = "mongoose";
-  version = "3.3.4";
+  version = "3.3.5";
 
   outputs = [
     "bin"
@@ -23,8 +23,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
-    rev = "v${suitesparseVersion}";
-    hash = "sha256-ai3Xne1ByP2hcM9L236pUyVsVohW6k0BX0DRXPq/jhw=";
+    tag = "v${suitesparseVersion}";
+    hash = "sha256-8CnN2P/W15GpK0nCNoRQongOrzcz5E8l9SgKksqLxd0=";
   };
 
   nativeBuildInputs = [
