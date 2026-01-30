From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] electron-source.electron_{38,39,40}: updates
Date: Fri, 30 Jan 2026 00:28:53 +0000
Message-ID: <485186.patch.89ba60124078@nixpkgs.nixlore.dev>
In-Reply-To: <485186@nixpkgs.nixlore.dev>
References: <485186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485186/commits/89ba6012407862cba8540074eaf127a5500decbd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecfe9c33e21340de4e428d6598d52b0a3ae1d02d)
---
 pkgs/development/tools/electron/info.json | 54 +++++++++++------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 5d81857c7929..7ebfabffe257 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1388,10 +1388,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-gSW1dI2PBGaLleuekWEI8Om/HE+V7w7QPy3wWxfN0V0=",
+                    "hash": "sha256-ptOkmAyByN8nR5/CpFJBLPeNI7zVbz0pqfQcWwbh3R4=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.7.2"
+                    "tag": "v38.8.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1725,10 +1725,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-ZfbpeoBBCULqhNQxL78ikXG1OOZI/EQDgcTqgUYY0KY=",
+                    "hash": "sha256-+/hfkGo3X0bM90vS2uto+6ax4PzMk8ME4BDtQPULOCg=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.21.1"
+                    "tag": "v22.22.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2650,10 +2650,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-R5AHeNFOeH7ZXipzM9u08KG5zJhkDDTW4kGt3BYYN64=",
+        "electron_yarn_hash": "sha256-JCd5N7Wf17TfVyhEw4JA225vdqXeyMKgADYzOagGYd8=",
         "modules": "139",
-        "node": "22.21.1",
-        "version": "38.7.2"
+        "node": "22.22.0",
+        "version": "38.8.0"
     },
     "39": {
         "chrome": "142.0.7444.265",
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-udrEpPg2LDThZDTXJ1jpkIEiDwlD7lRUJsV6HSwN0i8=",
+                    "hash": "sha256-5sOTpnllc27NEZIomvx5oosxKtc3oBm+Dk3r5PZ3f4c=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.3.0"
+                    "tag": "v39.4.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3049,10 +3049,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-ZfbpeoBBCULqhNQxL78ikXG1OOZI/EQDgcTqgUYY0KY=",
+                    "hash": "sha256-+/hfkGo3X0bM90vS2uto+6ax4PzMk8ME4BDtQPULOCg=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.21.1"
+                    "tag": "v22.22.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3998,13 +3998,13 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-veyZGCQJO23iQk4gmFo5oLASxamiYm4tAQSUS12IGxg=",
+        "electron_yarn_hash": "sha256-DyXKL0dXU+9K7EyR4WSsq49w3BOk/hHE6lW2uYS3AAw=",
         "modules": "140",
-        "node": "22.21.1",
-        "version": "39.3.0"
+        "node": "22.22.0",
+        "version": "39.4.0"
     },
     "40": {
-        "chrome": "144.0.7559.60",
+        "chrome": "144.0.7559.96",
         "chromium": {
             "deps": {
                 "gn": {
@@ -4013,15 +4013,15 @@
                     "version": "0-unstable-2025-12-01"
                 }
             },
-            "version": "144.0.7559.60"
+            "version": "144.0.7559.96"
         },
         "chromium_npm_hash": "sha256-13sgV/5BD7QvDLBAEmoLN5vongw+S5v5znvZcctxhWc=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-xd7eAfRiSMO0NavLy95b78e+fYCV3eGkAyVQhOixvaA=",
+                    "hash": "sha256-2K/lRbMxLhH1RImERMiwQrDrJPWSAI6ffAFG0rJmJaY=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "144.0.7559.60",
+                    "tag": "144.0.7559.96",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4060,10 +4060,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-/6WaLMcOqIyc02Gjm/B4DRLSsrhn9YkIngB1O9WfpkU=",
+                    "hash": "sha256-Nt/PmsLg3dfEQYUX9ifzWznvseJq4fSo8jOwMq/euEo=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v40.0.0"
+                    "tag": "v40.1.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4285,8 +4285,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-GJuT3rqNxvKkRTMvoMi8/QYda0y0RTkZLhb5v9QkwGA=",
-                    "rev": "a8d1e554a9bd35b0418ba7fd6b0bc005250a7703",
+                    "hash": "sha256-MsUmRx5fQYWbkPJ/JvaoT//qjPYy5xxZXIa3t5LDxSY=",
+                    "rev": "9e0e116de6735ab113349675d31a23c121254fe0",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4357,8 +4357,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-BmwsvTjgYQayFnyT9EfFzpCfbgdTt9xZlsUba0uJelg=",
-                    "rev": "d5efa4236f8676254c9f39ccfef18bd633de5fd3",
+                    "hash": "sha256-vLkWH/EiDHxl/dz4soKybQF1hgud/7MlnDhVPicYJGY=",
+                    "rev": "a3064782146fc247c488d44c1ad3496b29d55ec4",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5339,8 +5339,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-vyOtnPA3tAeorNOGTDuAnwJ/UtpjeO8z+RSjx9RIFFc=",
-                    "rev": "ad25f9ae50a53bee50f459bfee25fb1e6f64adc3",
+                    "hash": "sha256-gBzwGvl/tqj4Z6acdLN326I80kBLEk+Nn8oN6D193o4=",
+                    "rev": "6c2c296f23a5487ccb2536cf7c90d01f35d03077",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5349,6 +5349,6 @@
         "electron_yarn_hash": "sha256-XfBaGCIERh5B/xq7H5zcB9moB75X1QVR53i3LCpa0D8=",
         "modules": "143",
         "node": "24.11.1",
-        "version": "40.0.0"
+        "version": "40.1.0"
     }
 }
