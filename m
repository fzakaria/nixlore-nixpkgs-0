From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 158.0.4370.33 -> 158.0.4370.45
Date: Sat, 28 Nov 2026 18:49:26 +0000
Message-ID: <594669.patch.edd6869a81f1@nixpkgs.nixlore.dev>
In-Reply-To: <594669@nixpkgs.nixlore.dev>
References: <594669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594669/commits/edd6869a81f1731a94e417bf151fe4a0f7b665f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fdbb5856842143268c4fa6f9d1c66b0ff8013db)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 80269f7c7fc3..e8c91c295780 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.4370.33";
+    version = "158.0.4370.45";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-m84X0qg+EEvGdRAiGAxzKYc3nXigBSIdZ3qB+2WQaMs=";
+      hash = "sha256-z/Uajz+GUVrEBqoP3VnPdL01tOWkl/1A/djfkvo0+Rw=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.4370.33";
-    uuid = "775da8b5-3f9c-4856-a1c4-f4a02233035f";
+    version = "158.0.4370.45";
+    uuid = "bdd51869-d793-45e2-8a16-0b1d75630956";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-M9krcJhTEjLKjEcHrH5bDVckaUfb7Ft+hUFxf1MkVug=";
+      hash = "sha256-vrB1v7vArRjDZiVaU2MRKDzKKO6dAWt1xODtSAAhaQo=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index ca6083f5292c..587177ec0e3b 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "158.0.4370.33";
+  version = "158.0.4370.45";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-HUMMQ8+r/KUbOh2i3NFc2AKdolnCNurVVV8oJTX9fe8=";
-          mac64 = "sha256-08dVSYjuIa+bSu/l1Sb3pREJ9WIkIOqtA2NYPNdZQkk=";
-          linux64 = "sha256-BkXncoeevEu1F7Tv71HYm9b2Xfss25L4jwnYHwZugPc=";
+          mac64_m1 = "sha256-0eCdV4Tn+OG5BksxdtEcsinhhBxUDS/U+d1SMzP2SkQ=";
+          mac64 = "sha256-UXcdoRo5ekV/bFwv1+vZBtiafMsMnviTbgjZyZFf7XA=";
+          linux64 = "sha256-e65HWwIHDgF7w88Vz9WrdoTgy2n3FXQhd2cwL8rb/3A=";
         }
         .${driverArch};
       stripRoot = false;
