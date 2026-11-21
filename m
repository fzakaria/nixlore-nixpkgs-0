From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realvnc-vnc-viewer: 8.5.0 -> 8.6.2, fix build
Date: Sat, 21 Nov 2026 20:53:12 +0000
Message-ID: <591463.patch.3c4b85dfa49b@nixpkgs.nixlore.dev>
In-Reply-To: <591463@nixpkgs.nixlore.dev>
References: <591463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591463/commits/3c4b85dfa49b8816ebd2eb33c8ddd23b3c60a629
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix  | 2 +-
 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix   | 2 +-
 pkgs/by-name/re/realvnc-vnc-viewer/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
index c6a40c766974..a4bc84751b7e 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl rec {
     name = "RealVNC-Connect-Viewer-${finalAttrs.version}-MacOSX-universal.pkg";
     url = "https://downloads.realvnc.com/download/file/realvnc-connect-viewer/${name}";
-    hash = "sha256-+7lwjzGTIkAxp+CFb2chlAQ4TTr6EBPqWyQsC1JSVlk=";
+    hash = "sha256:0rpgvifx3r1acb2ny40k80c1ayxhi14wnnd88yw707qcqrg0ziz9";
   };
 
   dontPatch = true;
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
index 81359db1e7d6..ec32df2f2909 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
@@ -27,7 +27,7 @@ let
         "x86_64-linux" = fetchurl rec {
           name = "RealVNC-Connect-Viewer-${finalAttrs.version}-Linux-x64.rpm";
           url = "https://downloads.realvnc.com/download/file/realvnc-connect-viewer/${name}";
-          hash = "sha256-x/NG9ivYUbtrFxksglCLF+lGA2OO2VdEN1qPsvum7tQ=";
+          hash = "sha256-VNA7jxPzjanrMhOlFEi5D2N9cgOCNtv/ZuycTOTApzo=";
         };
       }
       .${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
index 858c0282a0f0..c43964e998af 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "realvnc-vnc-viewer";
-  version = "8.5.0";
+  version = "8.6.2";
 
   meta = {
     description = "VNC remote desktop client software by RealVNC";
