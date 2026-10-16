From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 155.0.4283.45 -> 155.0.4283.60
Date: Fri, 16 Oct 2026 02:52:18 +0000
Message-ID: <574681.patch.29774b8b14c5@nixpkgs.nixlore.dev>
In-Reply-To: <574681@nixpkgs.nixlore.dev>
References: <574681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574681/commits/29774b8b14c5427cafcb14eae950e4ce35bacae0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 7cfd8ec51171..54e92187b4d4 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "155.0.4283.45";
+    version = "155.0.4283.60";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-NayIGJ7ZG2DP9Eb7YCDKYFE84g+YUBDTxbmWEV4+xKQ=";
+      hash = "sha256-Csnu7G5nAGP/yIZlTyfNMbHwerfntxo/ipTSgJWmWmw=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "155.0.4283.45";
-    uuid = "6b10bfa6-9f61-4b45-8508-31f5cdc70657";
+    version = "155.0.4283.60";
+    uuid = "72ba2a27-3ce4-4f96-8da9-1a754b3a158a";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-ElNfXNqMhhLTXcywirzmwVZBEr6mcgl9K0n4pilLCT4=";
+      hash = "sha256-PHT4eAS0Cq647FBQDIvBBEm2wMYY8HQoXLDCNI6Z0Ko=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index 47cd20118cd8..644d4c226a51 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "155.0.4283.45";
+  version = "155.0.4283.60";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-Aco+wNDlEIW2b0niq1DSLog8YFKeiQtMnBlEO2+CppI=";
-          mac64 = "sha256-cZwCO9F5zdw8m/rdTQi++/Jdv5RBEVBfXhK1414aaKk=";
-          linux64 = "sha256-np93zquavQEwHRew+q7R6fn8rtuR+fkCSRailGv2hcA=";
+          mac64_m1 = "sha256-Sepdnv3FmEZHTlHXxzmyrrK098mTonUli+WMA1WLqsc=";
+          mac64 = "sha256-iaNLD57jkk4lYn6EJMPy9mEv2m3J0vXiwmZZsMhqfoc=";
+          linux64 = "sha256-0vNk6iGLfsLzthwTwmUXtyGPF7KyO/vADh82Tl8yIi8=";
         }
         .${driverArch};
       stripRoot = false;
