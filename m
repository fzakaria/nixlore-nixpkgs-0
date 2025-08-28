From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] electron-source.electron_36: 36.7.3 -> 36.8.1
Date: Thu, 28 Aug 2025 05:03:32 +0000
Message-ID: <437784.patch.a537f9f909e6@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/a537f9f909e66b6e9e11d588a79d5bb5494d73e6
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.8.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.7.3...v36.8.1

(cherry picked from commit 08bc668348bf3ef0a81da50d1a4f6a060cb61aa2)
---
 pkgs/development/tools/electron/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 739bfddfa752..1b5e1444754f 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1366,10 +1366,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-XywLLfMxQEMkRW9yev9tz52GxW0Hkg8DkdcBg4hTmCw=",
+                    "hash": "sha256-2D+/tEwerVQt9wHp2ECirBbguftCXzAy5/zTJa1458A=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.7.3"
+                    "tag": "v36.8.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1695,10 +1695,10 @@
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
@@ -2628,10 +2628,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "1lzjbq2r81hlzrhr7rxdfjq6z4h3k1106azn7mraj00d91cyp0af",
+        "electron_yarn_hash": "1lqvsfr1w32n4as7g7ms49jjdfw7sl1fyvg2640cpdgjs4dd96ky",
         "modules": "135",
-        "node": "22.17.1",
-        "version": "36.7.3"
+        "node": "22.18.0",
+        "version": "36.8.1"
     },
     "37": {
         "chrome": "138.0.7204.185",
