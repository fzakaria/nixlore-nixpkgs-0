From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/56] nsncd: 1.5.2 -> 1.5.3
Date: Sat, 19 Sep 2026 18:28:29 +0000
Message-ID: <565007.patch.c3f5869af0ac@nixpkgs.nixlore.dev>
In-Reply-To: <565007@nixpkgs.nixlore.dev>
References: <565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565007/commits/c3f5869af0ac24cf93821b80ce2ef7cde017d60b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsncd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index ce5f7ef6fd0f..dbd5f8d491c5 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "1.5.2";
+  version = "1.5.3";
 in
 
 rustPlatform.buildRustPackage {
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage {
     owner = "twosigma";
     repo = "nsncd";
     tag = "v${version}";
-    hash = "sha256-HNg2pf6dUQW95B8x/xWa53+GZVWzpTMRVeqWT3dp/M8=";
+    hash = "sha256-CyZlvyD8PDPxnIGoQrOvx++GLNBatqfM9c+Ekt0PXHs=";
   };
 
-  cargoHash = "sha256-kjxRhrgKPLCKWc3/gOvdcmQX7IdxFLuwcV7DRZIte78=";
+  cargoHash = "sha256-MC/WMnBrUr16tOhtP9ueHNLb2cLT8o3A6kwWOWLvFPk=";
 
   checkFlags = [
     # Relies on the test environment to be able to resolve "localhost"
