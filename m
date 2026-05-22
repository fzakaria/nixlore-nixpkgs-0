From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gftp: switch to GTK 3
Date: Fri, 22 May 2026 00:03:20 +0000
Message-ID: <522843.patch.11c1745faca6@nixpkgs.nixlore.dev>
In-Reply-To: <522843@nixpkgs.nixlore.dev>
References: <522843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522843/commits/11c1745faca631d84febd306b340923294d673ad
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.5-high
---
 pkgs/by-name/gf/gftp/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
index 68cf2bf9510e..1bb023756a27 100644
--- a/pkgs/by-name/gf/gftp/package.nix
+++ b/pkgs/by-name/gf/gftp/package.nix
@@ -5,24 +5,22 @@
   meson,
   ninja,
   gettext,
-  gtk2,
+  gtk3,
   ncurses,
   openssl,
   pkg-config,
   readline,
-  nix-update-script,
-  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gftp";
-  version = "2.9.1b-unstable-2025-05-12";
+  version = "2.9.1b-unstable-2026-03-30";
 
   src = fetchFromGitHub {
     owner = "masneyb";
     repo = "gftp";
-    rev = "48114635f7b7b1f9a5eda985021ea53b10a7a030";
-    hash = "sha256-unTsd2xX8Y71ItE3gYHoxUPgViK/xhZdx0IQYvDPaEc=";
+    rev = "f64d27b116be1fc444e0f50ec375847b72df65f7";
+    hash = "sha256-2CVRIrSOBi1AUoEKiyYhMmGcIIBnwMQ3EQsgBIvlXEs=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk2
+    gtk3
     ncurses
     openssl
     readline
