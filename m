From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] electron-source.electron_{38,39,40}: updates
Date: Fri, 13 Feb 2026 10:52:09 +0000
Message-ID: <490078.patch.2f4f52764280@nixpkgs.nixlore.dev>
In-Reply-To: <490078@nixpkgs.nixlore.dev>
References: <490078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490078/commits/2f4f527642804eb116b6e2e254cd39e8f96a63b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/electron/electron/releases/tag/v38.8.1
https://github.com/electron/electron/releases/tag/v39.5.2
https://github.com/electron/electron/releases/tag/v40.3.0
(cherry picked from commit 78211d3507cd8c71f90d419c536a2f2d970d9668)
---
 pkgs/development/tools/electron/info.json | 50 +++++++++++------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 7ebfabffe257..05cd211cea63 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1388,10 +1388,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-ptOkmAyByN8nR5/CpFJBLPeNI7zVbz0pqfQcWwbh3R4=",
+                    "hash": "sha256-+bkx3vLrCFOeI1ybSOU/f+7rkcbxrr+kEz07XNCVrmw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.8.0"
+                    "tag": "v38.8.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2650,10 +2650,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-JCd5N7Wf17TfVyhEw4JA225vdqXeyMKgADYzOagGYd8=",
+        "electron_yarn_hash": "sha256-hchGMv49A9KHPLIQ2v8356yg80GCwtnRcU6T/zLSLgI=",
         "modules": "139",
         "node": "22.22.0",
-        "version": "38.8.0"
+        "version": "38.8.1"
     },
     "39": {
         "chrome": "142.0.7444.265",
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-5sOTpnllc27NEZIomvx5oosxKtc3oBm+Dk3r5PZ3f4c=",
+                    "hash": "sha256-TmAZl/OLw00zZpPspdBUE7NasViq9IllCSM1NJu5UdU=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.4.0"
+                    "tag": "v39.5.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3998,13 +3998,13 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-DyXKL0dXU+9K7EyR4WSsq49w3BOk/hHE6lW2uYS3AAw=",
+        "electron_yarn_hash": "sha256-LJAAF+YlVgsUAmu37VSNPSRoUi9nc2pCsj0t6f7wWmQ=",
         "modules": "140",
         "node": "22.22.0",
-        "version": "39.4.0"
+        "version": "39.5.2"
     },
     "40": {
-        "chrome": "144.0.7559.96",
+        "chrome": "144.0.7559.134",
         "chromium": {
             "deps": {
                 "gn": {
@@ -4013,15 +4013,15 @@
                     "version": "0-unstable-2025-12-01"
                 }
             },
-            "version": "144.0.7559.96"
+            "version": "144.0.7559.134"
         },
         "chromium_npm_hash": "sha256-13sgV/5BD7QvDLBAEmoLN5vongw+S5v5znvZcctxhWc=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-2K/lRbMxLhH1RImERMiwQrDrJPWSAI6ffAFG0rJmJaY=",
+                    "hash": "sha256-XHmPaX372RoYLxNWadbKg0COV8Kksy9WkPQQHXvCZI4=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "144.0.7559.96",
+                    "tag": "144.0.7559.134",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4060,10 +4060,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-Nt/PmsLg3dfEQYUX9ifzWznvseJq4fSo8jOwMq/euEo=",
+                    "hash": "sha256-3iB13q4r4YXseVZivCBhZQj8wMMe/93cOR7BJefMdQs=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v40.1.0"
+                    "tag": "v40.3.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4357,8 +4357,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-vLkWH/EiDHxl/dz4soKybQF1hgud/7MlnDhVPicYJGY=",
-                    "rev": "a3064782146fc247c488d44c1ad3496b29d55ec4",
+                    "hash": "sha256-6osYh+ijcH7LEg1v7xGEf0zC36HZGMfqXP9Eq6g5WdU=",
+                    "rev": "f130475580017f9f87502343dbcfc0c76dccefe8",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4397,10 +4397,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-nDAuDTYmOeziiIm203x2NgTZl+3YRy0B3K4Fx8D+yNU=",
+                    "hash": "sha256-gfSrqDkXDdfFFzA5xCKeu8twCuFto78rEcBl2fheBBs=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.11.1"
+                    "tag": "v24.13.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4775,8 +4775,8 @@
             },
             "src/third_party/libvpx/source/libvpx": {
                 "args": {
-                    "hash": "sha256-PdRZyXurQkw3UWOH1MkkuzggJkt9Uxq472L4LkxaYtw=",
-                    "rev": "9a7674e1a83d1261a49776c8794b87c9bccc85d7",
+                    "hash": "sha256-5+TQo0qRaH1QnAgdQkJcGkKWYGPJO3hVIqqGEtHpwqk=",
+                    "rev": "14cd170a941f88e6fb145ebb873a3c8f87645834",
                     "url": "https://chromium.googlesource.com/webm/libvpx.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5339,16 +5339,16 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-gBzwGvl/tqj4Z6acdLN326I80kBLEk+Nn8oN6D193o4=",
-                    "rev": "6c2c296f23a5487ccb2536cf7c90d01f35d03077",
+                    "hash": "sha256-7jQ1WrY2+8s0tDjl4qzaZz/xdWrePiVvuJDI00YLd9k=",
+                    "rev": "0f9ccaeb4a88dbff7a7c86e998ceea7d6f947950",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-XfBaGCIERh5B/xq7H5zcB9moB75X1QVR53i3LCpa0D8=",
+        "electron_yarn_hash": "sha256-Mbi58CdqXaWIdRqdRXay9pSGpLaCQnwJjhv8cBJDUnE=",
         "modules": "143",
-        "node": "24.11.1",
-        "version": "40.1.0"
+        "node": "24.13.0",
+        "version": "40.3.0"
     }
 }
