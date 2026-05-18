From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] electron-source.electron_42: 42.0.1 -> 42.1.0
Date: Mon, 18 May 2026 14:15:40 +0000
Message-ID: <521597.patch.3dd6c112743f@nixpkgs.nixlore.dev>
In-Reply-To: <521597@nixpkgs.nixlore.dev>
References: <521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521597/commits/3dd6c112743f60b76251d5bb36435c7f1b4d6c01
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.1.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.0.1...v42.1.0

(cherry picked from commit 61de89a6feb86058f6716cd43b3418940f9caa36)
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 50ead26f6c3b..0fc383df7911 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -4202,10 +4202,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-uv2I4EVje8Dd5FgoC6jJOiISbd5kBbqI37so45R+Qy4=",
+                    "hash": "sha256-QVWPIw2G5ai9dCLZ6K1ZuJKydMFexA17X1gtB3XeXKc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.0.1"
+                    "tag": "v42.1.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -5513,7 +5513,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-PT4mxXZ2Dcao7/iouNhrFZbGwO7kFbdJANFfA8UR4Ew=",
+            "hash": "sha256-jNlIaaXY6CMDkmA+4a9HFJhHBOw0KkLhn16ysSYVyk8=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -5557,6 +5557,6 @@
         },
         "modules": "146",
         "node": "24.15.0",
-        "version": "42.0.1"
+        "version": "42.1.0"
     }
 }
