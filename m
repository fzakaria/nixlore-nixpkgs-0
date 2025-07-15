From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccinifier-gui: 8.0.0 -> 9.0.0
Date: Tue, 15 Jul 2025 21:38:18 +0000
Message-ID: <425581.patch.10b5af6d5015@nixpkgs.nixlore.dev>
In-Reply-To: <425581@nixpkgs.nixlore.dev>
References: <425581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425581/commits/10b5af6d501581075186da014bad1804a459b776
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccinifier-gui/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccinifier-gui/package.nix b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
index 7c3c44b13791..875a74173a2c 100644
--- a/pkgs/by-name/ca/catppuccinifier-gui/package.nix
+++ b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
@@ -11,7 +11,7 @@
   libsoup_2_4,
   fetchzip,
   openssl_3,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   gdk-pixbuf,
   pkg-config,
   makeDesktopItem,
@@ -19,15 +19,15 @@
   autoPatchelfHook,
 }:
 let
-  version = "8.0.0";
+  version = "9.0.0";
 in
 stdenv.mkDerivation {
   pname = "catppuccinifier-gui";
   inherit version;
 
   src = fetchzip {
-    url = "https://github.com/lighttigerXIV/catppuccinifier/releases/download/${version}/Catppuccinifer-Linux-${version}.zip";
-    hash = "sha256-fG6YhLsjvMUIWsOnm+GSOh6LclCAISPSRiDQdWLlAR4=";
+    url = "https://github.com/lighttigerXIV/catppuccinifier/releases/download/${version}/Catppuccinifer-Linux-${version}.tar.xz";
+    hash = "sha256-FtsO+3C5Ll1aYYCuohrPI2IQZsLyvBseXPzfK1sQgNc=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
   buildInputs = [
     curl
     wget
-    webkitgtk_4_0
+    webkitgtk_4_1
     gtk3
     cairo
     gdk-pixbuf
