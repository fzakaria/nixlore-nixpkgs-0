From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] electron-source.electron_42: 42.5.1 -> 42.7.0
Date: Fri, 21 Aug 2026 14:45:24 +0000
Message-ID: <555084.patch.b475d1727b10@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/b475d1727b104e21444e0a2d090bbccfc65d7dd8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.5.1...v42.7.0

(cherry picked from commit 524354e103dfca8661ddea462e4387864553674f)
---
 pkgs/development/tools/electron/info.json | 34 +++++++++++------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 06011617b2d3..bfccc0ef9ab3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1,6 +1,6 @@
 {
     "42": {
-        "chrome": "148.0.7778.271",
+        "chrome": "148.0.7778.280",
         "chromium": {
             "deps": {
                 "gn": {
@@ -9,15 +9,15 @@
                     "version": "0-unstable-2026-04-01"
                 }
             },
-            "version": "148.0.7778.271"
+            "version": "148.0.7778.280"
         },
         "chromium_npm_hash": "sha256-JuVcY8iFRDWcPcP4Pg+qm5rnTXkiVfNsqSkXbDWqsE8=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-RdJGQjP6IxEdtPMfF7HdmreurRoah7G90pjF8RSOyNg=",
+                    "hash": "sha256-NZcd9umCR00AsDyFm4u/nHYM1GVsnhw1H6hreL3Es7I=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "148.0.7778.271",
+                    "tag": "148.0.7778.280",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-OI1/fMv5PTfph7n01dcX3zGYcg6Uov2J2TQBSskqZ4I=",
+                    "hash": "sha256-9BwUlWGAFdC0fODJDXyFLmI5rf1GZrHAcuwCVrOGDN4=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.5.1"
+                    "tag": "v42.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -89,8 +89,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-UC8XJES8ObArvvKZ55KVvKlgUTjqM9Znx5u5BMQXekA=",
-                    "rev": "03e01c80b2176b32bdd2b2181cdd583410242e1c",
+                    "hash": "sha256-Yw032/YGfJyp0SPTBD1z1atAJGdEB21957V2h5EO74I=",
+                    "rev": "1ba8ec3afdee39c6b8d5c7268598b4beca530d07",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -289,8 +289,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-vZHlPC5rlk1ii98M9ALn2qqa/M6ItbqjaAILjJOIAO8=",
-                    "rev": "5fdf5521a2f59e5794fef5085eeef711b760de4f",
+                    "hash": "sha256-XysYenymd1xe1bzMYAW48Kx2DQPLvGsmpT1d+z10Fjk=",
+                    "rev": "bbf7b6b52742368f32634ca3f7210ddd28d149b5",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -409,10 +409,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-LUV3ieY+bQ6qhft+xeTSxPuTlnmpbxkRIcIVBz86Aco=",
+                    "hash": "sha256-jlyRCBNU4YV5NKwsibJFcp7dRerfDlNFoCjWU1H1aqE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.17.0"
+                    "tag": "v24.18.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1359,15 +1359,15 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-4FU9K9EHtkeK9FLkYRHF7jiJcwS69jcGgpnrRXIhM5o=",
-                    "rev": "30ffa551746d451373b9869d658251b2c21343e9",
+                    "hash": "sha256-QoGA3CdEZCwtNYdYRS4sDaYZWhsaYmsOybZXv2PxfQA=",
+                    "rev": "ba595dc892d82059793fe9e9af5d6bf6be43f8ca",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-hBJkcohC8tvCIjQgZYeH9tTY6zxa+HCiLQJsgX1HCe4=",
+            "hash": "sha256-0DiQw6UGeZ7BLNvUJihE77Io72AUfgcLMMmV+GxhfVw=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -1410,8 +1410,8 @@
             }
         },
         "modules": "146",
-        "node": "24.17.0",
-        "version": "42.5.1"
+        "node": "24.18.0",
+        "version": "42.7.0"
     },
     "43": {
         "chrome": "150.0.7871.47",
