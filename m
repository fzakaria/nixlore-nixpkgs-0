From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] electron-source.electron_42: 42.11.1 -> 42.11.3
Date: Wed, 09 Sep 2026 12:52:17 +0000
Message-ID: <561596.patch.396283181b31@nixpkgs.nixlore.dev>
In-Reply-To: <561596@nixpkgs.nixlore.dev>
References: <561596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561596/commits/396283181b31fbde056a0d5c4e3d2442e80daefa
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.1...v42.11.3
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 9a4f6bfe07a1..12322cf86c0c 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1462,10 +1462,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-/DOYo0wiJ0M8N9FbLb4JGE1GEeV2xw9eFlxgwTIZ2Wo=",
+                    "hash": "sha256-bnjzowPqh0+lbuAxxm3nFCzQ6gQtG7Qzuq03u58hs90=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.1"
+                    "tag": "v42.11.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2773,7 +2773,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-VovBpWz7O+6lAwHsk4fP/VUs2SPiaiKya59fe4+b5Fw=",
+            "hash": "sha256-fVqQdwstENinc1XTRar5d4CnO5BLb9U2+Z6jOSzAIsk=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -2817,7 +2817,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.1"
+        "version": "42.11.3"
     },
     "43": {
         "chrome": "150.0.7871.250",
