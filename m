From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] electron-source.electron_43: 43.2.0 -> 43.4.1
Date: Fri, 21 Aug 2026 14:45:30 +0000
Message-ID: <555084.patch.cb5295f15172@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/cb5295f15172a530272b656303eee75e9b0e7a5f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.2.0...v43.4.1

(cherry picked from commit b38e8b1347ea286dd64305f3ec09c81b6420d878)
---
 pkgs/development/tools/electron/info.json | 40 +++++++++++------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 951f46479a6a..b7f9e0e681f3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1414,7 +1414,7 @@
         "version": "42.9.3"
     },
     "43": {
-        "chrome": "150.0.7871.129",
+        "chrome": "150.0.7871.224",
         "chromium": {
             "deps": {
                 "gn": {
@@ -1423,15 +1423,15 @@
                     "version": "0-unstable-2026-05-27"
                 }
             },
-            "version": "150.0.7871.129"
+            "version": "150.0.7871.224"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-vO2/UI0MPa8Kpkr+hv4nABmzSwSkQO+Tq+eWPFCzd88=",
+                    "hash": "sha256-xlUNimJaRCiZKGaj3YtbVp2v8/jxbPiQHeSwX7o9ILQ=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "150.0.7871.129",
+                    "tag": "150.0.7871.224",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1478,10 +1478,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-Cv3XspF5/A4HCeSB+r3yilO9fMBtf5TBekG1ZM7eej8=",
+                    "hash": "sha256-sZMQ9KBxmW9xv5CiBgy0YBrxV2xlwrOWXR+f3YEp0H0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.2.0"
+                    "tag": "v43.4.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1511,8 +1511,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-fbjREn3D+quRRADGwR7V65BZt5b+1DgnsG4ZMhwGq6o=",
-                    "rev": "13e691adf3d4d3ebee2f7239731a07d3b9704956",
+                    "hash": "sha256-JzxdmLqaXc5vmaiXjVnatgXzKF1MmT1gBoQ/iTjjggU=",
+                    "rev": "674c1eb24c1250ddf5911ac46b5373cd084d4e78",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1711,8 +1711,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-tzomo+GTec2zixxk61gtlma/sjcBImgbLMwA+mIp1LM=",
-                    "rev": "01249a97332468dbdd6cf5edb8dd7bae77875de5",
+                    "hash": "sha256-ZcfSMBvdAdEJQv+qfwAe8EFHPAfPtuKLTIR5lDRKP3Q=",
+                    "rev": "d089fc91e7e4881362463faf8efe9ae435e34660",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1823,10 +1823,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-jlyRCBNU4YV5NKwsibJFcp7dRerfDlNFoCjWU1H1aqE=",
+                    "hash": "sha256-Pecc7wFTAcQmeCsXN6RGTuO1Wqyei+ChbpsJ7yBRHJI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.18.0"
+                    "tag": "v24.18.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2322,8 +2322,8 @@
             },
             "src/third_party/openh264/src": {
                 "args": {
-                    "hash": "sha256-tf0lnxATCkoq+xRti6gK6J47HwioAYWnpEsLGSA5Xdg=",
-                    "rev": "652bdb7719f30b52b08e506645a7322ff1b2cc6f",
+                    "hash": "sha256-KMn8T8jCs4tdsmrU/fEBd0IWnBdD702x9JdJ0p98ZGk=",
+                    "rev": "fca40fc19f5fb854609d297ae4bde71df72787c9",
                     "url": "https://chromium.googlesource.com/external/github.com/cisco/openh264"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2466,8 +2466,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-SWmoX+sNaw4KnlTBPt63uBSYfQavJejB3+Vlw/gtWX8=",
-                    "rev": "bee4c917220040e147f14964635ff92ce6c5a3f6",
+                    "hash": "sha256-Aux2Gp3Fgu5me3jZbwRAouGpEPIMzo/dQGkQLZJNf2Y=",
+                    "rev": "a81173f17b197686dc1e6c78515de86e92ddc861",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2789,8 +2789,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-bqzCZSpKdXgKv3O1I7ck1PEXCa/2jBT7hpBEKW0LgTA=",
-                    "rev": "2b2f69158528fdd9d86b778cfcc2d0a1c4f8c59f",
+                    "hash": "sha256-KCZnCIH6a9oAqMXZDsTuRQZv/JmdhasjlrQ5aYk/el4=",
+                    "rev": "17700469f857c3aaf7e2803a9b77b7b25ced9399",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2840,7 +2840,7 @@
             }
         },
         "modules": "148",
-        "node": "24.18.0",
-        "version": "43.2.0"
+        "node": "24.18.1",
+        "version": "43.4.1"
     }
 }
