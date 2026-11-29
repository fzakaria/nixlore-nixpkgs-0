From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm: 51.0 -> 51.2
Date: Sun, 29 Nov 2026 00:25:46 +0000
Message-ID: <594809.patch.8091099f1fec@nixpkgs.nixlore.dev>
In-Reply-To: <594809@nixpkgs.nixlore.dev>
References: <594809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594809/commits/8091099f1fec3e2d933425ff0ca82de07269cae7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gdm/-/compare/51.0...51.2

This fixes the following security issues:

CVE-2026-132858

CVE-2026-133445
https://github.com/NixOS/nixpkgs/issues/594121
https://gitlab.gnome.org/GNOME/gdm/-/work_items/1112

(cherry picked from commit c1cea80049643ff73f74835cc02aa9175f333c45)
---
 pkgs/by-name/gd/gdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index 13d2cec855fa..2d7981d6a5a4 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -42,7 +42,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdm";
-  version = "51.0";
+  version = "51.2";
 
   outputs = [
     "out"
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-LOWs9aQ4uPbcHRT9d3qRG+XusvermnxGABZiBbFdZTY=";
+    hash = "sha256-ueX5QLqKSipIj4T3VsG+W3nFIJMeBU6C20/pHTf+sD0=";
   };
 
   mesonFlags = [
