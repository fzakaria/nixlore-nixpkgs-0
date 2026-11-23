From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] electron-source.electron_45: 45.3.2 -> 45.3.4
Date: Mon, 23 Nov 2026 10:52:10 +0000
Message-ID: <592075.patch.9812f91835f4@nixpkgs.nixlore.dev>
In-Reply-To: <592075@nixpkgs.nixlore.dev>
References: <592075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592075/commits/9812f91835f4c6b7b9d503744a2f6a6800de5948
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.2...v45.3.4

(cherry picked from commit 58fe8f96c0fe6c7c4fd3f3b6a668f51f70476388)
---
 pkgs/development/tools/electron/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 5d1a3bca8e75..f75201631c80 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-IZe/ox0//hJ1/I9yix6xGLsNjSiTx+lBIavvL8OdGnU=",
+                    "hash": "sha256-d4tlK8gW1zduVaP8jr1/kVgLgdh5tP5VeNJl6dRj3yc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.3.2"
+                    "tag": "v45.3.4"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3344,10 +3344,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-eopWsv1cZaBYFFcj5wwYiZKBhzqyHquwC4sd5MDz9WY=",
+                    "hash": "sha256-+UMKDBSfUVFo1pn/Twf6Q7POeC+nEGmuTmeIS2DWj7E=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.2"
+                    "tag": "v24.22.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4342,7 +4342,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-+muaFFJGpZQbEWC0AV37wQUfBj7aoTzlZWfsVwazWSM=",
+            "hash": "sha256-Gtjd/IhN4+idrjsvaoRCdEJ0VLeNhFw/qFu6UYKBPBA=",
             "missing_hashes": {
                 "@napi-rs/canvas-android-arm64@npm:0.1.100": "6f6f512ab503625ec24466fe12d71f621629a0fe905d0f5e7732a566305d08b34f1e8eee00a5f0da52782c9bafed8a791d79f4c486e9aba4e6c4d83525827681",
                 "@napi-rs/canvas-darwin-arm64@npm:0.1.100": "4e0b54bc7f01970de7f41063d219a9e72da96ab7974975e0e80a914593794417e85f83499cd0d3459ab417483df47931696274d5dafcd6299e3d1a569d2af192",
@@ -4457,7 +4457,7 @@
             }
         },
         "modules": "150",
-        "node": "24.22.2",
-        "version": "45.3.2"
+        "node": "24.22.3",
+        "version": "45.3.4"
     }
 }
