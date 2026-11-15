From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] lxqt.lxqt-admin: 2.4.0 -> 2.5.0
Date: Sun, 15 Nov 2026 19:55:51 +0000
Message-ID: <588718.patch.9b83c0b7dab2@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/9b83c0b7dab23bccfa0af93105bd306fb6a56fb6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lxqt-admin/compare/2.4.0...2.5.0
---
 pkgs/desktops/lxqt/lxqt-admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-admin/default.nix b/pkgs/desktops/lxqt/lxqt-admin/default.nix
index 277d0e1dc70a..76f6c0ddaf7d 100644
--- a/pkgs/desktops/lxqt/lxqt-admin/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-admin/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxqt-admin";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-admin";
     rev = version;
-    hash = "sha256-SNEOqyLIDlOio4LttsCUgC/EnGcCSDTwPxhJo1lEvJE=";
+    hash = "sha256-vnJs1Uy4BNrVrNobQa5Prp5o0p8f+lC5xjbJ3joGrb8=";
   };
 
   nativeBuildInputs = [
