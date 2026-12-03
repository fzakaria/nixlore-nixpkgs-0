From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 51.4.0 -> 51.5.0
Date: Thu, 03 Dec 2026 20:46:36 +0000
Message-ID: <597204.patch.e478de02ecc0@nixpkgs.nixlore.dev>
In-Reply-To: <597204@nixpkgs.nixlore.dev>
References: <597204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597204/commits/e478de02ecc0598dd7ebe8753540a489ffdaeb31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0074d27d5f56d497c8bdf11d715e44c3ab9dc849)
---
 pkgs/by-name/ko/komikku/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 9eb514b232b5..fbd2780cd492 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromCodeberg,
+  appstream,
   blueprint-compiler,
   desktop-file-utils,
   gettext,
@@ -15,27 +16,28 @@
   librsvg,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   python3,
   webkitgtk_6_0,
   webp-pixbuf-loader,
   wrapGAppsHook4,
-  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "komikku";
-  version = "51.4.0";
+  version = "51.5.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mvEuw/13ahIqxggZkFWQ05EOl3zDGVnMznrr3ORTQ5k=";
+    hash = "sha256-eivAkMSalFGP7OpQUblG/0CT4bUszYcvwMwuz5PCF60=";
   };
 
   nativeBuildInputs = [
+    appstream
     blueprint-compiler
     desktop-file-utils
     gettext
