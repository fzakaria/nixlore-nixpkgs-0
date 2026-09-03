From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] electron-source.electron_42: 42.9.3 -> 42.11.1
Date: Thu, 03 Sep 2026 16:15:43 +0000
Message-ID: <559572.patch.6087990b8b55@nixpkgs.nixlore.dev>
In-Reply-To: <559572@nixpkgs.nixlore.dev>
References: <559572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559572/commits/6087990b8b5576d3684ba07b728ee28959e54539
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.9.3...v42.11.1
- Fixes CVE-2026-15764
- Fixes CVE-2026-15765
- Fixes CVE-2026-15766
- Fixes CVE-2026-15767
- Fixes CVE-2026-15768
- Fixes CVE-2026-15769
- Fixes CVE-2026-15770
- Fixes CVE-2026-15771
- Fixes CVE-2026-15772
- Fixes CVE-2026-15773
- Fixes CVE-2026-15774
- Fixes CVE-2026-15775
- Fixes CVE-2026-15776
- Fixes CVE-2026-15777
- Fixes CVE-2026-15778
---
 pkgs/development/tools/electron/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 9a8eb309964b..fe8c04d3a257 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1462,10 +1462,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-RGgR1Gi8EtRfuNQ86Q3y0a+ys0Um3ilmuykKtq6BHVI=",
+                    "hash": "sha256-/DOYo0wiJ0M8N9FbLb4JGE1GEeV2xw9eFlxgwTIZ2Wo=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.9.3"
+                    "tag": "v42.11.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1815,10 +1815,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-Pecc7wFTAcQmeCsXN6RGTuO1Wqyei+ChbpsJ7yBRHJI=",
+                    "hash": "sha256-wronyuFX5JzPJgMKWh8FaBx/hG6jopj/OdwyBxRhPGM=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.18.1"
+                    "tag": "v24.19.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2773,7 +2773,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-0DiQw6UGeZ7BLNvUJihE77Io72AUfgcLMMmV+GxhfVw=",
+            "hash": "sha256-VovBpWz7O+6lAwHsk4fP/VUs2SPiaiKya59fe4+b5Fw=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -2816,8 +2816,8 @@
             }
         },
         "modules": "146",
-        "node": "24.18.1",
-        "version": "42.9.3"
+        "node": "24.19.0",
+        "version": "42.11.1"
     },
     "43": {
         "chrome": "150.0.7871.224",
