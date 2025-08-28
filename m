From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] electron-source.electron_37: 37.2.6 -> 37.3.1
Date: Thu, 28 Aug 2025 05:03:33 +0000
Message-ID: <437784.patch.1c964d7d241c@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/1c964d7d241caee2b79af4ca319860ec2d081875
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.3.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.6...v37.3.1

(cherry picked from commit 164d30327916566928194823d3a033ff86f7ae2b)
---
 pkgs/development/tools/electron/info.json | 34 +++++++++++------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 1b5e1444754f..ba5feb04f48a 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2634,7 +2634,7 @@
         "version": "36.8.1"
     },
     "37": {
-        "chrome": "138.0.7204.185",
+        "chrome": "138.0.7204.235",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2644,15 +2644,15 @@
                     "version": "2025-05-21"
                 }
             },
-            "version": "138.0.7204.185"
+            "version": "138.0.7204.235"
         },
         "chromium_npm_hash": "sha256-8d5VTHutv51libabhxv7SqPRcHfhVmGDSOvTSv013rE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-ak77DywFKuMOKy+N73rTBFBMdv1wRJ8kSQCmB4lH+Nk=",
+                    "hash": "sha256-S3uarVWXVgo0xqWoLdbv/oe+iYdHUBZk1W4lhzQmI/I=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "138.0.7204.185",
+                    "tag": "138.0.7204.235",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2691,10 +2691,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-goJ68k58a4XFoXuWAqFhSLoVooK/n3IGOzyVgGlyrfM=",
+                    "hash": "sha256-NkNq6jKC8NHi/PAV8zru5WCCZFO7XLMwishzURfP2mc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.2.6"
+                    "tag": "v37.3.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2732,8 +2732,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-tkHvTkqbm4JtWnh41iu0aJ9Jo34hYc7aOKuuMQmST4c=",
-                    "rev": "e1dc0a7ab5d1f1f2edaa7e41447d873895e083bf",
+                    "hash": "sha256-SMjekUOo2ZXRhGRI11ZOsHp2F9jweTIdWiyqcBm6Ux8=",
+                    "rev": "4e2ac155b53f98f029303453dd8986ed1f16d7fc",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3028,10 +3028,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-Qog6QBWGikETuaGj1rWTMe8q9bMu1HSK8HBUrldVnpI=",
+                    "hash": "sha256-BspT1cIpjL7P5HlpqGlhmvLADae5XzVyyHAg/g9RISA=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.17.1"
+                    "tag": "v22.18.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3286,8 +3286,8 @@
             },
             "src/third_party/libaom/source/libaom": {
                 "args": {
-                    "hash": "sha256-pyLKjLG83Jlx6I+0M8Ah94ku4NIFcrHNYswfVHMvdrc=",
-                    "rev": "2cca4aba034f99842c2e6cdc173f83801d289764",
+                    "hash": "sha256-9MQJXOysMSmZsc1T5QEuUZoG9kbht9iSacGFATPkmPU=",
+                    "rev": "1a5d58271aa6133b6fa7da9fa365290cc4f2cc4d",
                     "url": "https://aomedia.googlesource.com/aom.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3954,16 +3954,16 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-/2cw/iZ9zbCMMiANUfsWpxYUzA3FDfUIrjoJh/jc0XI=",
-                    "rev": "54f355e9ad22c93162d7d9d94c849c729d64bee7",
+                    "hash": "sha256-PBD43Kfv81iewn60pfpIQBqHVd8j+tcR+VHn35YwdNc=",
+                    "rev": "82ea130494ea43ed0e1bba1ccf97e5db06668ba1",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "1lzjbq2r81hlzrhr7rxdfjq6z4h3k1106azn7mraj00d91cyp0af",
+        "electron_yarn_hash": "1lqvsfr1w32n4as7g7ms49jjdfw7sl1fyvg2640cpdgjs4dd96ky",
         "modules": "136",
-        "node": "22.17.1",
-        "version": "37.2.6"
+        "node": "22.18.0",
+        "version": "37.3.1"
     }
 }
