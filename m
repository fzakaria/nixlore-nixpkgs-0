From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] xdg-desktop-portal-xapp: 1.1.3 -> 1.2.3
Date: Sun, 15 Nov 2026 05:49:23 +0000
Message-ID: <588480.patch.97acfec4da16@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/97acfec4da16ffa735453ff3ffbd03198538f2a5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xdg-desktop-portal-xapp/compare/1.1.3...1.2.3
---
 pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
index 5fcaf5502746..4f5c1bdcfd8c 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  gettext,
   meson,
   ninja,
   pkg-config,
@@ -17,16 +18,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-xapp";
-  version = "1.1.3";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xdg-desktop-portal-xapp";
     rev = finalAttrs.version;
-    hash = "sha256-5gJmWj15jUVGhCf8jOl/eXHVisFdegbbx6pqz6btNTM=";
+    hash = "sha256-XknrK1k619FCmOZYJuaThtRTdl9dyw6Yh7ZKid+rg3Y=";
   };
 
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
