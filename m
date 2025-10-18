From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realvnc-vnc-viewer: 7.12.1 -> 7.15.1
Date: Sat, 18 Oct 2025 05:21:58 +0000
Message-ID: <453120.patch.4346451c0d27@nixpkgs.nixlore.dev>
In-Reply-To: <453120@nixpkgs.nixlore.dev>
References: <453120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453120/commits/4346451c0d27a014dc7af35e42803f980dafbe20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix  | 2 +-
 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix   | 2 +-
 pkgs/by-name/re/realvnc-vnc-viewer/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
index 34dad92842bb..72d5bcb065f9 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl rec {
     name = "VNC-Viewer-${finalAttrs.version}-MacOSX-universal.dmg";
     url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-    hash = "sha256-SiBlw9ihKDLDWBPUxn3cfM0jbUaWDxQ9JDaeDNczQ7c=";
+    hash = "sha256-nWS7XsAQFcp2uoXXzT+a542Q9vwloZEQHqf4eieKqUA=";
   };
   sourceRoot = ".";
 
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
index 87152c4da86c..5c10eabb2ee0 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux" = fetchurl rec {
         name = "VNC-Viewer-${finalAttrs.version}-Linux-x64.rpm";
         url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-        hash = "sha256-fwMfQdOyLnYVfdBj80JHWT+CnKpq/9oM5oNF3aP+jgo=";
+        hash = "sha256-rIOP7d8qrOeMgaQRYo+GRXT1fLnPegdpONT0p5aBCxM=";
       };
     }
     .${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
index 5c769651e219..66adad778a2f 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "realvnc-vnc-viewer";
-  version = "7.12.1";
+  version = "7.15.1";
 
   meta = {
     description = "VNC remote desktop client software by RealVNC";
