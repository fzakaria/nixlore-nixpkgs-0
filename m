From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotwell: 0.32.15 -> 0.32.16
Date: Wed, 03 Jun 2026 23:33:49 +0000
Message-ID: <527783.patch.fd2f3a0e6445@nixpkgs.nixlore.dev>
In-Reply-To: <527783@nixpkgs.nixlore.dev>
References: <527783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527783/commits/fd2f3a0e644553a1c954d2aa426a41125456b844
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/shotwell/-/compare/shotwell-0.32.15...shotwell-0.32.16
---
 pkgs/by-name/sh/shotwell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index 491773b9b6f5..b6551a61213c 100644
--- a/pkgs/by-name/sh/shotwell/package.nix
+++ b/pkgs/by-name/sh/shotwell/package.nix
@@ -23,7 +23,7 @@
   json-glib,
   gcr,
   libgee,
-  gexiv2,
+  gexiv2_0_16,
   gettext,
   desktop-file-utils,
   gdk-pixbuf,
@@ -39,11 +39,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotwell";
-  version = "0.32.15";
+  version = "0.32.16";
 
   src = fetchurl {
     url = "mirror://gnome/sources/shotwell/${lib.versions.majorMinor finalAttrs.version}/shotwell-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-rBAmDzguGjGTu7DayBQxY/HKNVRvp2Ez1ULjkK90Lzo=";
+    sha256 = "sha256-tzpL4XQIGq8nR12+wIjPoeHzJ5AtwVgI12qk7e+dL4M=";
   };
 
   nativeBuildInputs = [
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     libgee
     libgudev
-    gexiv2
+    gexiv2_0_16
     gsettings-desktop-schemas
     libraw
     json-glib
