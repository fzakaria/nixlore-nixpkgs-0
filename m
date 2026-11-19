From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 157.0.4341.57 -> 157.0.4341.60
Date: Thu, 19 Nov 2026 21:28:26 +0000
Message-ID: <590612.patch.963b95cfe34a@nixpkgs.nixlore.dev>
In-Reply-To: <590612@nixpkgs.nixlore.dev>
References: <590612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590612/commits/963b95cfe34a40f7a840004195d97e529007062d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a22d17cfb621700b53735184e839d86b98a8a50a)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index fca42220ada8..4b23439d8a42 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "157.0.4341.57";
+    version = "157.0.4341.60";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-NI0/4L6ZichpTGbVZtEY26JzBEWZ4/UP0h9HtQ15LVU=";
+      hash = "sha256-SSstM22cM3gU23LFEpOAcDjuAQRlRCfyg/00S8oXxQA=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "157.0.4341.57";
-    uuid = "4954144b-ab73-4063-96c5-df06a4f523a8";
+    version = "157.0.4341.60";
+    uuid = "e6f68d66-b355-497a-9ea2-dde37f87e4cb";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-cHdtpiHwIMNmzqh2IPQpQLmrYVwDHvVlGBfhD8VRQd4=";
+      hash = "sha256-0Ep0e3QsdM7RsAC3bLjOvuF9BbsKi/tczvaquD9wqrA=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index 16ce7fc1abf4..b95bcfefbf32 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "157.0.4341.57";
+  version = "157.0.4341.60";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-IqW4ENYFfI5tT4AWY1i1h9wZq3X2zm/HSPRbqUF3aZQ=";
-          mac64 = "sha256-8wq1hKvBY38XBMn7Zq1kT7p1qEbLnOXPXcFnBgBXY5U=";
-          linux64 = "sha256-cc4B6vg4P+sUD3dm9wUxy1u4ZY2I0c/NVgOt8wruoCg=";
+          mac64_m1 = "sha256-0a2oxgAXcesL6X/v4wbPJ331Ix5LG5HovjrmcTIiq44=";
+          mac64 = "sha256-usYQzmWUSHRdb35pZqZXbUvCnVmpS2j8z0pxfBTIxcI=";
+          linux64 = "sha256-21JSNsmPfITuff5b1/p45bdDgDZPhZPanVH8FGz50MA=";
         }
         .${driverArch};
       stripRoot = false;
