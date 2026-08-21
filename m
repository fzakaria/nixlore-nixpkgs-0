From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] electron-source.electron_43: 43.1.1 -> 43.2.0
Date: Fri, 21 Aug 2026 14:45:27 +0000
Message-ID: <555084.patch.3ed6c1e64624@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/3ed6c1e646248e000fd1c5186ac4142150fdf614
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.1.1...v43.2.0

(cherry picked from commit 90ba4924ca2f7a670b2c8558be7e57c5d52ae9c9)
---
 pkgs/development/tools/electron/info.json | 30 +++++++++++------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 8ea0d971374a..2dee37e9cecf 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1414,7 +1414,7 @@
         "version": "42.7.1"
     },
     "43": {
-        "chrome": "150.0.7871.114",
+        "chrome": "150.0.7871.129",
         "chromium": {
             "deps": {
                 "gn": {
@@ -1423,15 +1423,15 @@
                     "version": "0-unstable-2026-05-27"
                 }
             },
-            "version": "150.0.7871.114"
+            "version": "150.0.7871.129"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-cv8hKDZOAzReQB4JEh8mjjFW9djHXxNbFIRdzkDdYnU=",
+                    "hash": "sha256-vO2/UI0MPa8Kpkr+hv4nABmzSwSkQO+Tq+eWPFCzd88=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "150.0.7871.114",
+                    "tag": "150.0.7871.129",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1478,10 +1478,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-S8fZ19JV2l1RhTXlaBtmPCdRRh7Mf9FEMmWpXzm9fIE=",
+                    "hash": "sha256-Cv3XspF5/A4HCeSB+r3yilO9fMBtf5TBekG1ZM7eej8=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.1.1"
+                    "tag": "v43.2.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1511,8 +1511,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-7X8FSWCA+BpAXbUPvjPyiGagmVXsadRGAY5haAEzRL8=",
-                    "rev": "8d3c5a8caebd836b99fa32062951a401910eba33",
+                    "hash": "sha256-fbjREn3D+quRRADGwR7V65BZt5b+1DgnsG4ZMhwGq6o=",
+                    "rev": "13e691adf3d4d3ebee2f7239731a07d3b9704956",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2225,8 +2225,8 @@
             },
             "src/third_party/libyuv": {
                 "args": {
-                    "hash": "sha256-FXFSC9dRb/KhSQdhJUqKEUpZbzU8ZpVnoSXtF/HPiJI=",
-                    "rev": "3c5fa6ef272f6077d76816ee3d6a697ef1d6d272",
+                    "hash": "sha256-FGl0xK7ooaRFzFBxuV6oOu3h1x2b/myLLO2En3xgVCk=",
+                    "rev": "8aeb3a9ca36341a640528e59b34b5d641080dca8",
                     "url": "https://chromium.googlesource.com/libyuv/libyuv.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2466,8 +2466,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-KZGrztOKaT368KSCxiJAqnsgINpNODUlaXnH/maQNIA=",
-                    "rev": "14d05ec761901b6e9e9193af8b347ab3a7f6fed0",
+                    "hash": "sha256-SWmoX+sNaw4KnlTBPt63uBSYfQavJejB3+Vlw/gtWX8=",
+                    "rev": "bee4c917220040e147f14964635ff92ce6c5a3f6",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2789,8 +2789,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-gjuH2HQAC0poQileS8JLusocBDoShuaQ9pbaAXmFj4g=",
-                    "rev": "ce0af5c0d181678bcda077c68d4beaec2854ad16",
+                    "hash": "sha256-bqzCZSpKdXgKv3O1I7ck1PEXCa/2jBT7hpBEKW0LgTA=",
+                    "rev": "2b2f69158528fdd9d86b778cfcc2d0a1c4f8c59f",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2841,6 +2841,6 @@
         },
         "modules": "148",
         "node": "24.18.0",
-        "version": "43.1.1"
+        "version": "43.2.0"
     }
 }
