From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] komikku: 50.11.0 -> 51.0.0
Date: Tue, 18 Aug 2026 12:57:34 +0000
Message-ID: <553914.patch.91336d53d892@nixpkgs.nixlore.dev>
In-Reply-To: <553914@nixpkgs.nixlore.dev>
References: <553914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553914/commits/91336d53d89287a63e3604b26545187e638f4c8b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikku/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 4cf72f9503a4..86a1c3e2f9fd 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -8,6 +8,7 @@
   gobject-introspection,
   blueprint-compiler,
   gtk4,
+  gtksourceview5,
   libadwaita,
   libglycin,
   webkitgtk_6_0,
@@ -24,14 +25,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "komikku";
-  version = "50.11.0";
+  version = "51.0.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WO0wqDZP6rIe7B2oboJctQ302Ot2ooecqCSWOERdURg=";
+    hash = "sha256-5YEvYdkktoIEWoyTLop4tNVxG69/qPneOO0i0nW/Tfg=";
   };
 
   nativeBuildInputs = [
@@ -50,6 +51,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     glib
     glib-networking
     gtk4
+    gtksourceview5
     libadwaita
     libglycin
     webkitgtk_6_0
@@ -72,6 +74,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pygobject3
     pyjwt
     pypdf
+    pytesseract
     python-magic
     rarfile
     requests
