From: "Polina Vishneva" <poli@0iq.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stamp: 0-unstable-2026-07-13 -> 0-unstable-2026-08-24
Date: Sun, 30 Aug 2026 13:18:13 +0000
Message-ID: <558024.patch.adcbe72d496e@nixpkgs.nixlore.dev>
In-Reply-To: <558024@nixpkgs.nixlore.dev>
References: <558024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558024/commits/adcbe72d496ef84ff77bda6d84466b0cb2867355
X-GitHub-Login: poli0iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stamp/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
index ca8aa92575b1..3df8a95fffa1 100644
--- a/pkgs/by-name/st/stamp/package.nix
+++ b/pkgs/by-name/st/stamp/package.nix
@@ -12,6 +12,7 @@
   blueprint-compiler,
   evolution-data-server-gtk4,
   glib-networking,
+  gpgme,
   gst_all_1,
   libportal-gtk4,
   libpsl,
@@ -20,7 +21,7 @@
 
 stdenv.mkDerivation {
   pname = "stamp";
-  version = "0-unstable-2026-07-13";
+  version = "0-unstable-2026-08-24";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,8 +29,8 @@ stdenv.mkDerivation {
     domain = "gitlab.gnome.org";
     owner = "jbrummer";
     repo = "stamp";
-    rev = "9bce220c9e094c4d616009ebc87499a68ffc14aa";
-    hash = "sha256-mplowqsBTT9ibLxD8pbaIeLSd1pindgXLSPKBjseul8=";
+    rev = "7b40424fd5e3bb97b7be0fd8be3f2b1759ccefd4";
+    hash = "sha256-1RpYMe30ymkb9iy9RwYNahsYqAxPlGrDYy3HfYn/7nM=";
   };
 
   dontUseCmakeConfigure = true;
@@ -46,6 +47,7 @@ stdenv.mkDerivation {
   buildInputs = [
     evolution-data-server-gtk4
     glib-networking
+    gpgme
     gst_all_1.gstreamer
     libadwaita
     libportal-gtk4
