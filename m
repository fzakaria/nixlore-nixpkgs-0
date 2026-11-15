From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] lxqt.lxqt-qtplugin: 2.4.0 -> 2.5.0
Date: Sun, 15 Nov 2026 19:56:01 +0000
Message-ID: <588718.patch.00d8b76f51da@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/00d8b76f51da49d4145974973e4bde2cca3841ad
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lxqt-qtplugin/compare/2.4.0...2.5.0
---
 pkgs/desktops/lxqt/lxqt-qtplugin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix b/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix
index f997136a5a74..7c1aaca523d7 100644
--- a/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lxqt-qtplugin";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-qtplugin";
     tag = finalAttrs.version;
-    hash = "sha256-Ax12jHeNTyEI+2dYj9aW8S6wzDVKN+I9U7ufhx6rycQ=";
+    hash = "sha256-VmZMTaI48L43YmE5HZy7IiI2joJULgUOm8Xz/yJLARQ=";
   };
 
   nativeBuildInputs = [
