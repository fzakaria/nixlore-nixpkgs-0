From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] electron-source.electron_{38,39,40}: updates
Date: Wed, 25 Feb 2026 20:33:08 +0000
Message-ID: <494145.patch.fbb9ce7e2190@nixpkgs.nixlore.dev>
In-Reply-To: <494145@nixpkgs.nixlore.dev>
References: <494145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494145/commits/fbb9ce7e2190f3ff4e5c12be53ee5a8cb772f246
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/releases/tag/v38.8.2
https://github.com/electron/electron/releases/tag/v38.8.4

https://github.com/electron/electron/releases/tag/v39.6.0
https://github.com/electron/electron/releases/tag/v39.6.1

https://github.com/electron/electron/releases/tag/v40.4.0
https://github.com/electron/electron/releases/tag/v40.4.1
https://github.com/electron/electron/releases/tag/v40.5.0
https://github.com/electron/electron/releases/tag/v40.6.0
(cherry picked from commit dae6af97b9bee9eb2dea5b0a6eb94b704484b4b4)
---
 pkgs/development/tools/electron/info.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 05cd211cea63..6628179434f1 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1388,10 +1388,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-+bkx3vLrCFOeI1ybSOU/f+7rkcbxrr+kEz07XNCVrmw=",
+                    "hash": "sha256-wiH+czPd/gMNCyfxC0+O5rte7ANTHZoI+9s3K7zdTMA=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.8.1"
+                    "tag": "v38.8.4"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2650,10 +2650,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-hchGMv49A9KHPLIQ2v8356yg80GCwtnRcU6T/zLSLgI=",
+        "electron_yarn_hash": "sha256-5De4AlohrAGDEICs6+abn0j6SqToq4OuOwClLwudb6E=",
         "modules": "139",
         "node": "22.22.0",
-        "version": "38.8.1"
+        "version": "38.8.4"
     },
     "39": {
         "chrome": "142.0.7444.265",
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-TmAZl/OLw00zZpPspdBUE7NasViq9IllCSM1NJu5UdU=",
+                    "hash": "sha256-mpc3PvMjRo/Y8fL5CsS9UiQdpfwfisCdlOi69xv/Ekc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.5.2"
+                    "tag": "v39.6.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3998,13 +3998,13 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-LJAAF+YlVgsUAmu37VSNPSRoUi9nc2pCsj0t6f7wWmQ=",
+        "electron_yarn_hash": "sha256-l24z99s6gwdwkAnFex/tFxLpOlN72SS0j1rWP0V3LmA=",
         "modules": "140",
         "node": "22.22.0",
-        "version": "39.5.2"
+        "version": "39.6.1"
     },
     "40": {
-        "chrome": "144.0.7559.134",
+        "chrome": "144.0.7559.177",
         "chromium": {
             "deps": {
                 "gn": {
@@ -4013,15 +4013,15 @@
                     "version": "0-unstable-2025-12-01"
                 }
             },
-            "version": "144.0.7559.134"
+            "version": "144.0.7559.177"
         },
         "chromium_npm_hash": "sha256-13sgV/5BD7QvDLBAEmoLN5vongw+S5v5znvZcctxhWc=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-XHmPaX372RoYLxNWadbKg0COV8Kksy9WkPQQHXvCZI4=",
+                    "hash": "sha256-dTlmKYKWyqOBqqwKEaziVlvGE7uFea3oTyM+lQgmVME=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "144.0.7559.134",
+                    "tag": "144.0.7559.177",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4060,10 +4060,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-3iB13q4r4YXseVZivCBhZQj8wMMe/93cOR7BJefMdQs=",
+                    "hash": "sha256-K8ucr3C7TW8MZeqYKK/penpQF7Vd+hT67dneGng+/bA=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v40.3.0"
+                    "tag": "v40.6.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4397,10 +4397,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-gfSrqDkXDdfFFzA5xCKeu8twCuFto78rEcBl2fheBBs=",
+                    "hash": "sha256-Xy0hxw1F8I0q60RJAJ4YlXwxl7t3PnMVOQM8dP3gka0=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.13.0"
+                    "tag": "v24.13.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -5346,9 +5346,9 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-Mbi58CdqXaWIdRqdRXay9pSGpLaCQnwJjhv8cBJDUnE=",
+        "electron_yarn_hash": "sha256-+7UFFBC4awv3Eg7aB5fKgIysAA2QIpds7s7xN2DuoP8=",
         "modules": "143",
-        "node": "24.13.0",
-        "version": "40.3.0"
+        "node": "24.13.1",
+        "version": "40.6.0"
     }
 }
