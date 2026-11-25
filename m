From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] microsoft-edge: 157.0.4341.60 -> 158.0.4370.33
Date: Wed, 25 Nov 2026 10:08:22 +0000
Message-ID: <592968.patch.e4407cb881ed@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/e4407cb881ed6da2c8e7c2eacd1dcd8d7b18f4c4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b93f7b142ff4fac43342bfc7fea6574116ffd227)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 4b23439d8a42..80269f7c7fc3 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "157.0.4341.60";
+    version = "158.0.4370.33";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-SSstM22cM3gU23LFEpOAcDjuAQRlRCfyg/00S8oXxQA=";
+      hash = "sha256-m84X0qg+EEvGdRAiGAxzKYc3nXigBSIdZ3qB+2WQaMs=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "157.0.4341.60";
-    uuid = "e6f68d66-b355-497a-9ea2-dde37f87e4cb";
+    version = "158.0.4370.33";
+    uuid = "775da8b5-3f9c-4856-a1c4-f4a02233035f";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-0Ep0e3QsdM7RsAC3bLjOvuF9BbsKi/tczvaquD9wqrA=";
+      hash = "sha256-M9krcJhTEjLKjEcHrH5bDVckaUfb7Ft+hUFxf1MkVug=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index b95bcfefbf32..ca6083f5292c 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "157.0.4341.60";
+  version = "158.0.4370.33";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-0a2oxgAXcesL6X/v4wbPJ331Ix5LG5HovjrmcTIiq44=";
-          mac64 = "sha256-usYQzmWUSHRdb35pZqZXbUvCnVmpS2j8z0pxfBTIxcI=";
-          linux64 = "sha256-21JSNsmPfITuff5b1/p45bdDgDZPhZPanVH8FGz50MA=";
+          mac64_m1 = "sha256-HUMMQ8+r/KUbOh2i3NFc2AKdolnCNurVVV8oJTX9fe8=";
+          mac64 = "sha256-08dVSYjuIa+bSu/l1Sb3pREJ9WIkIOqtA2NYPNdZQkk=";
+          linux64 = "sha256-BkXncoeevEu1F7Tv71HYm9b2Xfss25L4jwnYHwZugPc=";
         }
         .${driverArch};
       stripRoot = false;
