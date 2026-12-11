From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.337 -> 2.1.345
Date: Fri, 11 Dec 2026 05:39:49 +0000
Message-ID: <600637.patch.54d8a59f0c24@nixpkgs.nixlore.dev>
In-Reply-To: <600637@nixpkgs.nixlore.dev>
References: <600637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600637/commits/54d8a59f0c24a22d782b061ccbbd5dac1e18c766
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 56 +++++++++----------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index caa23ab5986b..4be0bef0059e 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,64 +1,60 @@
 {
-  "version": "2.1.337",
+  "version": "2.1.345",
   "manifestSignatureEnforcement": "flag",
-  "commit": "880a43ce831a9c306f0191847d8afc895dd017e8",
-  "buildDate": "2026-12-04T05:08:27Z",
+  "commit": "7167d16771ed74eb835d477bdd63ccb1682ae2d5",
+  "buildDate": "2026-12-10T17:13:16Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "84368621dcb97a94a811160bd2b00dbe890f14e96251c51d115d9a15e3655eea",
-      "size": 139368897,
+      "checksum": "ed8766181916b8e1ecbcbefc950baf2c579e16c879c253dd9b318aedc662618a",
+      "size": 111789590,
       "bundle": {
-        "checksum": "f5064fa63cce3c1c8672d1043f0581b1f655cf3b6e4b90898ebd01ac8c9a5984",
-        "size": 139372412
+        "checksum": "e2e7c90ab5e33e385a6e52695f339a3e63273c2f8744299901258f61b3d7296e",
+        "size": 111792091
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "73cb73726ce7c0ab53b969a0c143dd26224ecbe859f08493edab13acc7d2358a",
-      "size": 147105616,
+      "checksum": "aee879d4b53bb00ceb89b9fbb18ce769bfe012d5c11d439fc42dcd6692e1f721",
+      "size": 116037905,
       "bundle": {
-        "checksum": "56ff900bf913a3edb2ae331edd40f2c4371529513768aa803eb614ec5c9e7d05",
-        "size": 147100681
+        "checksum": "f7373d06f680815009006a00aac832c0237bec79ea98492a57bbd21dd8989168",
+        "size": 116040395
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "7f5746dff209ed41aa3fdd20c65b1f33b85e77e3748f393d681e846583001523",
-      "size": 147719810
+      "checksum": "d93afa15236be5901ac798ba8f4ca13b173cfb00b791386c0dad0146942ef92e",
+      "size": 120815321
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "ed9c665a03a0c26f0fb42e8b7a1d50772ed0f38bebcbecaf15960b54e5f5c3ca",
-      "size": 150951829
+      "checksum": "6a14abf06806ea602b4c4d21f876d2c3cb5af0f8e1959b9e53db774283db6e5c",
+      "size": 121911142
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "a93bcdc4b275d574e85e8231e40563dc2126051b5270586c457a6b0cd36ce3a9",
-      "size": 141541527
+      "checksum": "0f1720231beacd89fdb529d56ec2b61c2a39c021789d60c4879936471a60aff6",
+      "size": 118492452
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "2499d9d6c86d64d96bc9306c562981d5c6b597f7685262b92b9b092adb63c63d",
-      "size": 144348366
+      "checksum": "6d4f6ca9c8939bf4bedb5c03b218b4e51cced88abd36822d6b0847a70cae4f90",
+      "size": 119592282
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "898e4a1935aea454a0c3f14cdf70b359403f554cdd2e3dad66d6a0aa712de375",
-      "size": 133164633
+      "checksum": "a93061786b48b09eeb048e562cc7605749b0c47dfffbf43ee4e28479e84a84f2",
+      "size": 124502681
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "3e6610f872eb5c4039a3b391150903496edfbc3df8cea5bcf4a837decbd14e4d",
-      "size": 148401051
+      "checksum": "a708a0cb5db18f292103cd146f69340b3064cf1d4b9b0b4dd00854a86b94abc1",
+      "size": 122615804
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.305",
-      "0.3.306",
-      "0.3.307",
-      "0.3.308",
       "0.3.309",
       "0.3.310",
       "0.3.311",
@@ -84,7 +80,11 @@
       "0.3.333",
       "0.3.334",
       "0.3.335",
-      "0.3.336"
+      "0.3.336",
+      "0.3.337",
+      "0.3.339",
+      "0.3.340",
+      "0.3.341"
     ],
     "harnessSchema": 1
   }
