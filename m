From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.10.9 -> 0.10.10
Date: Tue, 24 Nov 2026 23:20:30 +0000
Message-ID: <592737.patch.f7a3d3dd4267@nixpkgs.nixlore.dev>
In-Reply-To: <592737@nixpkgs.nixlore.dev>
References: <592737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592737/commits/f7a3d3dd42670e11edf8bee324e8604cc668d315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.10.9...0.10.10

Changelog: https://github.com/trufae/parla/releases/tag/0.10.10
---
 pkgs/by-name/pa/parla/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 9bd7be0b30e6..5a6440b8915d 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -6,6 +6,7 @@
   json-glib,
   lib,
   libadwaita,
+  libseccomp,
   libzip,
   meson,
   ninja,
@@ -20,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.10.9";
+  version = "0.10.10";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-rrBkH+Uy/Nw6UZR0glM7RA38/A8EyWcP5seuuvPWmEw=";
+    hash = "sha256-+7NWucxV00bcdDMAsiOUM74ALYyICFD+7dArDdmhdxc=";
   };
 
   nativeBuildInputs = [
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     json-glib
     libadwaita
+    libseccomp
     libzip
     webkitgtk_6_0
   ]
