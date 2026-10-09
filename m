From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] electron-source.electron_44: 44.5.1 -> 44.7.0
Date: Fri, 09 Oct 2026 08:28:27 +0000
Message-ID: <572052.patch.b92dd82ef271@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/b92dd82ef27180273f4c9d7d12d83aa678e341a9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.5.1...v44.7.0

(cherry picked from commit 1a55fb0280dddd474cb0dfa0d6576adc0c2d11f3)
---
 pkgs/development/tools/electron/info.json | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 802218b90927..03ca2e4202a5 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2960,10 +2960,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-qipLsjTjdjS/NYWXMnFGz2RI7yzFuIdtqJuX6mC2QPY=",
+                    "hash": "sha256-rSRqH31akFsn2zrFoLM2RMf9SIaWa+ePWwzkWGSAzH4=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.5.1"
+                    "tag": "v44.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4068,10 +4068,10 @@
             },
             "src/third_party/squirrel.mac": {
                 "args": {
-                    "hash": "sha256-sNfy005jRNuT+csMhZ0ynu30EpdGSfOdgf2JvNnE7+c=",
+                    "hash": "sha256-a3tHUhcHvbSIldW+26hdLvcNE+3MzGq4/YLyvlLq650=",
                     "owner": "Squirrel",
                     "repo": "Squirrel.Mac",
-                    "rev": "8d808803bc89ec0e2aa1450474856dfee3b00c6b"
+                    "rev": "fffea30e4a339a7f7d69a3391314b72548d209bd"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4093,6 +4093,15 @@
                 },
                 "fetcher": "fetchFromGitHub"
             },
+            "src/third_party/squirrel.mac/vendor/Sparkle": {
+                "args": {
+                    "hash": "sha256-Zczfh7k4zKPsHRcH4/lLGBgKziJgxWnGJCyM3TJCXc8=",
+                    "owner": "sparkle-project",
+                    "repo": "Sparkle",
+                    "rev": "79bc9e872948e47877e76f194cb0c8e0412b0b90"
+                },
+                "fetcher": "fetchFromGitHub"
+            },
             "src/third_party/swiftshader": {
                 "args": {
                     "hash": "sha256-Sh37PDWiFRb2+ffSgapeZK6nPx9+cOl1U8hYuwNUXOA=",
@@ -4303,7 +4312,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-Qhuv4eunoVjXQks72J4+bw/y7VoYvegUDziJkHDOnfM=",
+            "hash": "sha256-o40KUJ1YYQ9ImompIMsovGQT3kuXDKJyfZHW/k7+8mE=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -4373,6 +4382,6 @@
         },
         "modules": "149",
         "node": "24.21.0",
-        "version": "44.5.1"
+        "version": "44.7.0"
     }
 }
