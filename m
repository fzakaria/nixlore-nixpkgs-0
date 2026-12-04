From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 158.0.4370.45 -> 158.0.4370.61
Date: Fri, 04 Dec 2026 17:53:27 +0000
Message-ID: <597590.patch.25dba6a1a020@nixpkgs.nixlore.dev>
In-Reply-To: <597590@nixpkgs.nixlore.dev>
References: <597590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597590/commits/25dba6a1a0200d2dc163753e13f367a9138aad8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a26a23e0400033531947ed5eec6cd7523eafdcb4)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 607033e5259d..4341b4568890 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.4370.45";
+    version = "158.0.4370.61";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-z/Uajz+GUVrEBqoP3VnPdL01tOWkl/1A/djfkvo0+Rw=";
+      hash = "sha256-K06cdvv0Ax2YFBGTkSdjo9+df1qoL+jBoQ8/WOGWjt8=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.4370.45";
-    uuid = "bdd51869-d793-45e2-8a16-0b1d75630956";
+    version = "158.0.4370.61";
+    uuid = "982946aa-7f5f-4124-a957-c84b783c0f64";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-vrB1v7vArRjDZiVaU2MRKDzKKO6dAWt1xODtSAAhaQo=";
+      hash = "sha256-1YWCyEgxhIRal0JJmscvyIKmOSAUca1WliWEvlaeNlE=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index 587177ec0e3b..8ff7d40f2c6d 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "158.0.4370.45";
+  version = "158.0.4370.61";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-0eCdV4Tn+OG5BksxdtEcsinhhBxUDS/U+d1SMzP2SkQ=";
-          mac64 = "sha256-UXcdoRo5ekV/bFwv1+vZBtiafMsMnviTbgjZyZFf7XA=";
-          linux64 = "sha256-e65HWwIHDgF7w88Vz9WrdoTgy2n3FXQhd2cwL8rb/3A=";
+          mac64_m1 = "sha256-QiTpM9XDvjfxXuaAQsFb4CaVpR4ItJXMCV1wF0DtwLA=";
+          mac64 = "sha256-zwlP040Zpdw5xpKDPPGZbDRYqcb3drv0Q6qoRYC5P58=";
+          linux64 = "sha256-CwiPbt/pE6S8AYAIKmc4llJO3mQ6ST/waaAVwkV7z1s=";
         }
         .${driverArch};
       stripRoot = false;
