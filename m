From: "Chase Dillard" <c.dillard@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 1.3.0 -> 1.3.1
Date: Sun, 25 Oct 2026 03:59:47 +0000
Message-ID: <578620.patch.ffd502212034@nixpkgs.nixlore.dev>
In-Reply-To: <578620@nixpkgs.nixlore.dev>
References: <578620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578620/commits/ffd502212034dcb4c425d9a51c0f5e70fc6d8620
X-GitHub-Login: Risa-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index ce4e04a05545..ba03ba38fd13 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -24,15 +24,15 @@ let
   sources = {
     aarch64-darwin = {
       suffix = "native-mac-aarch64";
-      hash = "sha256-I5+aiUEGJgacOlDeTJrWlPfy25SRicEyHzPkAcTpXQA=";
+      hash = "sha256-WvBjrpQIWnA1lswCuzkPjo+QHQQ9O7Vpz2bg2xzRSUM=";
     };
     aarch64-linux = {
       suffix = "native-linux-aarch64";
-      hash = "sha256-rjZpyeXzFTFIoNYAVMOHwnzUYh45Ir3RX3HYhYR3mc4=";
+      hash = "sha256-/p9tDYqbks1JJqWy1tAGcGoE98hWZH23cSvospb46oo=";
     };
     x86_64-linux = {
       suffix = "native-linux-amd64";
-      hash = "sha256-pY9O2Pl+dLxopknRifCqr0bVHRFq/m0pfJBPnfVWA7U=";
+      hash = "sha256-+5Sqk4mAPwMwyAq+ZDC6hCc0bLQdvAZmQY1S984focQ=";
     };
   };
 
@@ -42,7 +42,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "1.3.0";
+  version = "1.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
