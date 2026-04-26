From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-gnome: 49.0 -> 50.0; gsettings-desktop-schemas: 49.1 -> 50.1
Date: Sun, 26 Apr 2026 15:58:50 +0000
Message-ID: <513727.patch.0b0fe8022434@nixpkgs.nixlore.dev>
In-Reply-To: <513727@nixpkgs.nixlore.dev>
References: <513727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513727/commits/0b0fe8022434982b5980494a1b00b545693f9a5a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-desktop-portal-gnome:
Diff: https://gitlab.gnome.org/GNOME/xdg-desktop-portal-gnome/-/compare/49.0...50.0?from_project_id=16052
Changelog: https://gitlab.gnome.org/GNOME/xdg-desktop-portal-gnome/-/blob/50.0/NEWS

gsettings-desktop-schemas:
Diff: https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/compare/49.1...50.1?from_project_id=1669
Changelog: https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/blob/50.1/NEWS
---
 pkgs/by-name/gs/gsettings-desktop-schemas/package.nix | 4 ++--
 pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix b/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
index 758c2489138c..bcff3cd981a2 100644
--- a/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
+++ b/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gsettings-desktop-schemas";
-  version = "49.1";
+  version = "50.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gsettings-desktop-schemas/${lib.versions.major version}/gsettings-desktop-schemas-${version}.tar.xz";
-    hash = "sha256-d3p/g9XlqAdrm/gJyyQQGxsbqcIwI148PejhOWjtDmM=";
+    hash = "sha256-CiqiUIJnJYXRb82rYcew4z8DX7h0dlBceU8pVlr6SFs=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix
index e7ecf7ff7168..95c538036275 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-gnome/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-gnome";
-  version = "49.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/xdg-desktop-portal-gnome/${lib.versions.major finalAttrs.version}/xdg-desktop-portal-gnome-${finalAttrs.version}.tar.xz";
-    hash = "sha256-QB2vzfjLkR8JwI0oE/d03YZBJ6v8qT/0yvH8TJtexNI=";
+    hash = "sha256-zu7y+2izSz9mo97wozKiKnCvJyZB+2xQBlt6L949V1k=";
   };
 
   nativeBuildInputs = [
