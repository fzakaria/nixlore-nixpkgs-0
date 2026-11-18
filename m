From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] electron-source.electron_44: 44.11.3 -> 44.11.4
Date: Wed, 18 Nov 2026 14:21:52 +0000
Message-ID: <589934.patch.3107740c3226@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/3107740c3226c999b767e69ded95621b6e817d75
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.3...v44.11.4

(cherry picked from commit 7173dc2fdbd13284630b80bb1a575e48900e992a)
---
 pkgs/development/tools/electron/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 07942901cb7b..6e240fc70fa3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-itZYJ6BmJFSX+LcLb7elB1erDyj484cwhKikilQZgl8=",
+                    "hash": "sha256-oSsESiSxaLZbuP9RTV43/RIz3xzxVydF4SmeYqs8Zvk=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.11.3"
+                    "tag": "v44.11.4"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1864,10 +1864,10 @@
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
@@ -2854,7 +2854,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-uPMmYNUPFw7LC/MUr6duZYjVgcaJ2Q5DN6qO+iCqXao=",
+            "hash": "sha256-Epqlt33VXrxFtZ2TppkXs0DMZUptqjPm4jH/LjUaJgs=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -2923,8 +2923,8 @@
             }
         },
         "modules": "149",
-        "node": "24.22.2",
-        "version": "44.11.3"
+        "node": "24.22.3",
+        "version": "44.11.4"
     },
     "45": {
         "chrome": "156.0.8078.80",
