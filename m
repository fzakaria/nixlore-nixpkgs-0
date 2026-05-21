From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] electron-source.electron_42: 42.2.0 -> 42.3.0
Date: Thu, 21 May 2026 08:05:54 +0000
Message-ID: <522548.patch.b06f2ab17fe1@nixpkgs.nixlore.dev>
In-Reply-To: <522548@nixpkgs.nixlore.dev>
References: <522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522548/commits/b06f2ab17fe1e6af1a6e08fbd1e4a0e94d9a5991
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.3.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.2.0...v42.3.0
---
 pkgs/development/tools/electron/info.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 5ccfb48fe11a..6dfceabfa803 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -4146,7 +4146,7 @@
         "version": "41.7.1"
     },
     "42": {
-        "chrome": "148.0.7778.97",
+        "chrome": "148.0.7778.180",
         "chromium": {
             "deps": {
                 "gn": {
@@ -4155,15 +4155,15 @@
                     "version": "0-unstable-2026-04-01"
                 }
             },
-            "version": "148.0.7778.97"
+            "version": "148.0.7778.180"
         },
         "chromium_npm_hash": "sha256-JuVcY8iFRDWcPcP4Pg+qm5rnTXkiVfNsqSkXbDWqsE8=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-nr/bMzJ+4b7/WeT3yG6rddGHvBi51ZzDTdQLIvJYBtg=",
+                    "hash": "sha256-Cjna6Z4uzdyuqZCacu01f1p2DoNl/x7NaZmU/NoiD3k=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "148.0.7778.97",
+                    "tag": "148.0.7778.180",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4202,10 +4202,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-UshbCxXPTrY2YQetb0B8OLohlLhQ1EHbl/zP7eNV9Yk=",
+                    "hash": "sha256-HwfRacBv+em/gF+eEm+hAX+k/ZUBzj9DP30aPpydWXk=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.2.0"
+                    "tag": "v42.3.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4235,8 +4235,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-3KVTEBcnQTn99ccdKzylzUvua2jlS4g8/nfIDdLk6ug=",
-                    "rev": "cc0e3572e8789f4a184dd9714a04b3d98ae81015",
+                    "hash": "sha256-HcfKm7UQmg3wMDOytmaYzm7Z7gRdOrRoqAKaE0ZdI4E=",
+                    "rev": "50fd896fb21cca91f325812d01d1e971593efc73",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4709,8 +4709,8 @@
             },
             "src/third_party/harfbuzz/src": {
                 "args": {
-                    "hash": "sha256-/RT2OPWFiVwFqmNS4o+gE0JrcVO1cQDkCkgrSEe7BzE=",
-                    "rev": "4fc96139259ebc35f40118e0382ac8037d928e5c",
+                    "hash": "sha256-HWb3QbPl+RE2oI/Jwv5BjKwv9UnJ8VcJvk+uGy9cAqM=",
+                    "rev": "f027b8e9039f73bf803eae684fee2eb2d30e4180",
                     "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4733,8 +4733,8 @@
             },
             "src/third_party/icu": {
                 "args": {
-                    "hash": "sha256-yQ55MGzqkVkp/arTlmKqySBvQFtaPaBk9UUAFE0imhE=",
-                    "rev": "ff7995a708a10ab44db101358083c7f74752da9f",
+                    "hash": "sha256-rNErsn11FZUh8GXAl7jK+NyLHIKrQR3LuoM1qFFGtmM=",
+                    "rev": "3859e64eed5d34544b27fbcab0ac1685ce83df3c",
                     "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5190,8 +5190,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-HsKHffZWTls362kjokxzdhaxb/xJD1g70VHGk9l6GVM=",
-                    "rev": "afe8b760ada5128164f9826866b4381a3463df41",
+                    "hash": "sha256-eOjFuMmXr9YtZ0e4yDB8JMjTrNWEg5OlTkAMGuHZIWE=",
+                    "rev": "a2888b27a98e4ff30085d4d2dba8a1a99baf6dfb",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5465,8 +5465,8 @@
             },
             "src/third_party/webrtc": {
                 "args": {
-                    "hash": "sha256-jTJv53qt971Va5q6MaULysYiChBVmsFYxG9fzkcE0ak=",
-                    "rev": "9600e77d854090669817d22aa2fc941ee92aaacd",
+                    "hash": "sha256-k5cHE4XURJQrPURmXk4MMNV5k8+ryKfjmsVTzARRro4=",
+                    "rev": "9a7f650bcd14f241d20f88f4e1ea3b7300de72ac",
                     "url": "https://webrtc.googlesource.com/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5505,8 +5505,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-x2FGL3J+JaWO1m6jBrcayR7Vlz90fYEAuufm4PULYyM=",
-                    "rev": "ddc9a95905de5268332a8f0216dc2bc67d26e829",
+                    "hash": "sha256-+cQdsWTgIohd3yOCsNCprSr4Ctes77fWGdmPxN2tQlM=",
+                    "rev": "ad6e4525c418a92147c8247ef9d144ce4c242a38",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5557,6 +5557,6 @@
         },
         "modules": "146",
         "node": "24.15.0",
-        "version": "42.2.0"
+        "version": "42.3.0"
     }
 }
