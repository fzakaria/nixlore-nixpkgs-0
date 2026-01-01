From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shutter: sort perlModules list
Date: Thu, 01 Jan 2026 14:50:35 +0000
Message-ID: <475912.patch.6d0c8cddcb05@nixpkgs.nixlore.dev>
In-Reply-To: <475912@nixpkgs.nixlore.dev>
References: <475912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475912/commits/6d0c8cddcb05e4b2d444a15c3b5188165ba18f6c
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shutter/package.nix | 60 ++++++++++++++---------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/sh/shutter/package.nix b/pkgs/by-name/sh/shutter/package.nix
index b2ab729e4fe2..8486719d875b 100644
--- a/pkgs/by-name/sh/shutter/package.nix
+++ b/pkgs/by-name/sh/shutter/package.nix
@@ -16,50 +16,50 @@
 
 let
   perlModules = with perlPackages; [
-    ImageMagick
     Cairo
+    CairoGObject
+    CarpAlways
+    commonsense
+    EncodeLocale
     FileBaseDir
-    FileWhich
     FileCopyRecursive
-    XMLSimple
-    XMLTwig
-    XMLParser
-    SortNaturally
-    LocaleGettext
-    ProcProcessTable
-    X11Protocol
-    ProcSimple
+    FileWhich
+    Glib
+    GlibObjectIntrospection
+    GooCanvas2
+    GooCanvas2CairoTypes
+    Gtk3
+    Gtk3ImageView
+    HTMLForm
+    HTMLParser
+    HTMLTagset
+    HTTPCookies
+    HTTPDate
+    HTTPMessage
     ImageExifTool
+    ImageMagick
     JSON
     JSONMaybeXS
-    PathClass
+    LocaleGettext
     LWP
     LWPProtocolHttps
     Moo
     NetDBus
-    TryTiny
-    HTTPMessage
-    HTTPDate
-    HTMLForm
-    HTMLParser
-    HTMLTagset
-    HTTPCookies
-    EncodeLocale
-    URI
-    CarpAlways
-    GlibObjectIntrospection
     NumberBytesHuman
-    CairoGObject
-    Readonly
-    Gtk3ImageView
-    Gtk3
-    Glib
     Pango
-    GooCanvas2
-    GooCanvas2CairoTypes
-    commonsense
+    PathClass
+    ProcProcessTable
+    ProcSimple
+    Readonly
+    SortNaturally
     SubQuote
+    TryTiny
     TypesSerialiser
+    URI
+    X11Protocol
+    XMLParser
+    XMLSimple
+    XMLTwig
   ];
 in
 stdenv.mkDerivation rec {
