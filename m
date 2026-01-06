From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 1.1.5.1 -> 1.1.5.2
Date: Tue, 06 Jan 2026 12:21:58 +0000
Message-ID: <477424.patch.502db2e60971@nixpkgs.nixlore.dev>
In-Reply-To: <477424@nixpkgs.nixlore.dev>
References: <477424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477424/commits/502db2e609718241a2d4886f281d30cf847315a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piliplus/git-hashes.json   |  6 +--
 pkgs/by-name/pi/piliplus/package.nix       |  2 +-
 pkgs/by-name/pi/piliplus/pubspec.lock.json | 46 ++++++----------------
 pkgs/by-name/pi/piliplus/src-info.json     |  8 ++--
 4 files changed, 21 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index 9e8f69dc75b7..a6d6d59bc8fe 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -1,12 +1,12 @@
 {
   "auto_orientation": "sha256-0QOEW8+0PpBIELmzilZ8+z7ozNRxKgI0BzuBS8c1Fng=",
-  "canvas_danmaku": "sha256-RYzzXg+nV9jT+OrPnR/popIkvbyDQRj7FLM6hOdxcJY=",
+  "canvas_danmaku": "sha256-sDPx6esfeiS7xp7brwcJaKuTnIpxqZdPAqV4o9i6fLc=",
   "chat_bottom_container": "sha256-um9KwZUDxWBhFsGHfv00TjPzxDHmp43TLRF0GwuV1xs=",
   "extended_nested_scroll_view": "sha256-Vjv5zp5c0Xob1H8/U0+lUueLqOKo7qwusOCchdt3Z7M=",
-  "file_picker": "sha256-V2tLEkvwVa8BfcdnVBJkwVbcrTs6Rd5XAEw04eJOM1E=",
+  "file_picker": "sha256-yOZwX6GrA+91WtpXuVf7eM5gdI6mxmdxkSe+dgnHvj4=",
   "floating": "sha256-0Xd9dsXJCQ/r/8Nb16oM+M8Jdw+r4QzGmU++HpqF/v0=",
   "flutter_sortable_wrap": "sha256-Qj9Lzh+pJy+vHznGt5M3xwoJtaVtt00fxm4JJXL4bFI=",
-  "get": "sha256-aJJyQAFWFLS2dIUTITkRHOeW9IFQOcEsMuQOkBDhGu8=",
+  "get": "sha256-xaq4u761yVgfNvU8Ei3JhJPQLoGTIMOiOD0JiBb3ykg=",
   "material_design_icons_flutter": "sha256-KMwjnzJJj8nemCqUCSwYafPOwTYbtoHNenxstocJtz4=",
   "media_kit": "sha256-M8z6KGoKrhYFpnXnP+5sHjHMGJe04djKTxnkvLVtBtU=",
   "media_kit_libs_android_video": "sha256-M8z6KGoKrhYFpnXnP+5sHjHMGJe04djKTxnkvLVtBtU=",
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index a9a12c65409f..ae31f9d38936 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -13,7 +13,7 @@
 let
   srcInfo = lib.importJSON ./src-info.json;
   description = "Third-party Bilibili client developed in Flutter";
-  version = "1.1.5.1";
+  version = "1.1.5.2";
 in
 flutter338.buildFlutterApplication {
   pname = "piliplus";
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index 7619b2ed80ac..5817edf1e5ec 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -296,7 +296,7 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "e13ec72d2406b1ede94bbeec64dd0941a7dd9ac2",
+        "resolved-ref": "16ee8cec19a324653f0a3b54897134c5e77ae613",
         "url": "https://github.com/bggRGjQaUbCoE/canvas_danmaku.git"
       },
       "source": "git",
@@ -423,16 +423,6 @@
       "source": "hosted",
       "version": "4.0.8"
     },
-    "crclib": {
-      "dependency": "direct main",
-      "description": {
-        "name": "crclib",
-        "sha256": "800f2226cd90c900ddcaaccb79449eabe690627ee8c7046737458f1a2509043d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0"
-    },
     "cross_file": {
       "dependency": "transitive",
       "description": {
@@ -659,11 +649,11 @@
       "description": {
         "path": ".",
         "ref": "mod",
-        "resolved-ref": "4c03c3413a915fa82f58d4591bfe3b62709a6edf",
+        "resolved-ref": "e9f51575d0103880f4d0ad64f314bc57d0b49cf1",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_file_picker.git"
       },
       "source": "git",
-      "version": "10.3.7"
+      "version": "10.3.8"
     },
     "file_selector_linux": {
       "dependency": "transitive",
@@ -996,7 +986,7 @@
       "description": {
         "path": ".",
         "ref": "version_4.7.2",
-        "resolved-ref": "579a8978a922e6c57cebd001320f78674e040418",
+        "resolved-ref": "4f5c47f38bde5df0abd6481702b2d8ec199a0e49",
         "url": "https://github.com/bggRGjQaUbCoE/getx.git"
       },
       "source": "git",
@@ -1113,14 +1103,14 @@
       "version": "4.1.2"
     },
     "image": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "image",
-        "sha256": "4e973fcf4caae1a4be2fa0a13157aa38a8f9cb049db6529aa00b4d71abc4d928",
+        "sha256": "492bd52f6c4fbb6ee41f781ff27765ce5f627910e1e0cbecfa3d9add5562604c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.4"
+      "version": "4.7.2"
     },
     "image_cropper": {
       "dependency": "direct main",
@@ -1913,11 +1903,11 @@
       "dependency": "transitive",
       "description": {
         "name": "sentry",
-        "sha256": "10a0bc25f5f21468e3beeae44e561825aaa02cdc6829438e73b9b64658ff88d9",
+        "sha256": "9b2fe138df1a104f6e41d8ebf2b1e4fe39d4370d2200eb4eea29913d38b8b33b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.8.0"
+      "version": "9.9.1"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -2196,16 +2186,6 @@
       "source": "hosted",
       "version": "0.5.2"
     },
-    "tuple": {
-      "dependency": "transitive",
-      "description": {
-        "name": "tuple",
-        "sha256": "a97ce2013f240b2f3807bcbaf218765b6f301c3eff91092bcfa23a039e7dd151",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.2"
-    },
     "typed_data": {
       "dependency": "transitive",
       "description": {
@@ -2240,11 +2220,11 @@
       "dependency": "transitive",
       "description": {
         "name": "uri_parser",
-        "sha256": "ff4d2c720aca3f4f7d5445e23b11b2d15ef8af5ddce5164643f38ff962dcb270",
+        "sha256": "051c62e5f693de98ca9f130ee707f8916e2266945565926be3ff20659f7853ce",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
+      "version": "3.0.2"
     },
     "url_launcher": {
       "dependency": "direct main",
@@ -2420,11 +2400,11 @@
       "dependency": "transitive",
       "description": {
         "name": "watcher",
-        "sha256": "592ab6e2892f67760543fb712ff0177f4ec76c031f02f5b4ff8d3fc5eb9fb61a",
+        "sha256": "f52385d4f73589977c80797e60fe51014f7f2b957b5e9a62c3f6ada439889249",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.4"
+      "version": "1.2.0"
     },
     "waterfall_flow": {
       "dependency": "direct main",
diff --git a/pkgs/by-name/pi/piliplus/src-info.json b/pkgs/by-name/pi/piliplus/src-info.json
index d06a6767a910..78d9a44b25fa 100644
--- a/pkgs/by-name/pi/piliplus/src-info.json
+++ b/pkgs/by-name/pi/piliplus/src-info.json
@@ -1,6 +1,6 @@
 {
-  "rev": "3741fe54ff386f50c91e17b16046cb429648bb6a",
-  "revCount": 4442,
-  "commitDate": 1765360801,
-  "hash": "sha256-Y+/ukiy4DE6ofcE+PDvRdmSpAOKG4pfg7QOPyyzLvFU="
+  "rev": "3d95165d468062e04e1efe62eddb01aa98044351",
+  "revCount": 4519,
+  "commitDate": 1767413769,
+  "hash": "sha256-fTTaimA+cT60XTgTdjrljWvDJwLfRO/bxJ2KcVGFIa0="
 }
