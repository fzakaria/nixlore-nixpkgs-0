From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 51.4.0 -> 51.5.0
Date: Thu, 03 Dec 2026 20:39:07 +0000
Message-ID: <597202.patch.9bf7106e8f38@nixpkgs.nixlore.dev>
In-Reply-To: <597202@nixpkgs.nixlore.dev>
References: <597202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597202/commits/9bf7106e8f381f6831691ae0be5527c620c44d05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0074d27d5f56d497c8bdf11d715e44c3ab9dc849)
---
 pkgs/by-name/ko/komikku/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index eb2a0452d9a9..2a4d30c4dc65 100644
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
