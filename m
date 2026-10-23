From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 155.0.4283.62 -> 156.0.4314.42
Date: Fri, 23 Oct 2026 13:00:52 +0000
Message-ID: <577848.patch.2e7f9a0cf1af@nixpkgs.nixlore.dev>
In-Reply-To: <577848@nixpkgs.nixlore.dev>
References: <577848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577848/commits/2e7f9a0cf1afa7c4bb677f295c520fd34e2eccb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e83329b3d6df7311017cf23303cdbd01c2a4ebe)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 431f049ec62a..400636becea6 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "155.0.4283.62";
+    version = "156.0.4314.42";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-PlODTZ1uUFvFfmv/RNks/ozwvtkGTojvxbDY8cdfcPo=";
+      hash = "sha256-qGQvgp4QX+ekrEQFSOb6frcmtJ//j/xqJ/PQ+yWltAU=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "155.0.4283.62";
-    uuid = "709306ae-6f10-4efb-8abb-f6899182f264";
+    version = "156.0.4314.42";
+    uuid = "f082dcef-be0f-4c7c-83a8-ff101a911cf2";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-KStX9RSRe+iVddHooRJt7Ch1fLDEJGeDFofyVIvnixc=";
+      hash = "sha256-eMIfTwvMp+kUgF3ms+k4vURkz47X0DkiVsDMr8W5bdo=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index 0d2becb6982d..7909a3d14989 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "155.0.4283.62";
+  version = "156.0.4314.42";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-ZKxY8zypkbAk787urOwN5XaGLPumg8Ir5nZSMl74RZQ=";
-          mac64 = "sha256-4X13pZ/jDs4iU1oqs/nHXYi92w5vApG+kuJ2PH1W+fw=";
-          linux64 = "sha256-DvuHwh0O1QL29rUAMnmtmWPEL6hhEc1f0sRsKIUar5Q=";
+          mac64_m1 = "sha256-IM7UgWiTdQC3s/GGnanzLbxX3LjTR0MP6Flz2D2cwmA=";
+          mac64 = "sha256-bvmQnGSsrOs//cr49bMoRMQ18gruOdPqC/x3GCSAFSk=";
+          linux64 = "sha256-+PrXbYFHFr7BbFggxwfB3Qs5aXOnrGPddE7pM9pBTms=";
         }
         .${driverArch};
       stripRoot = false;
