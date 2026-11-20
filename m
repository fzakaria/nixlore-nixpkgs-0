From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.328 -> 2.1.329
Date: Fri, 20 Nov 2026 07:05:08 +0000
Message-ID: <590755.patch.dea7c97bf97b@nixpkgs.nixlore.dev>
In-Reply-To: <590755@nixpkgs.nixlore.dev>
References: <590755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590755/commits/dea7c97bf97bd0f5b35abd2ddd52c7c20de6e414
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 2e00b628f083..08bc548a85ea 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.328",
+  "version": "2.1.329",
   "manifestSignatureEnforcement": "flag",
-  "commit": "e96a84ee7f68e91a62663957e57e2ae3c6cc1e5f",
-  "buildDate": "2026-11-18T21:58:47Z",
+  "commit": "6a49dd29d929a6fe40c060bbccfeb5a7f037c958",
+  "buildDate": "2026-11-19T16:46:21Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "5c1e357bada5a66373e0705cb0e1213d3e49d086de0dcc11892e3063bc9da5dc",
-      "size": 121772280,
+      "checksum": "702e5ce4475e0446e7a7a1eef148f251f5e5e47b0902b6ae2e7b00f3d426f2a2",
+      "size": 123321368,
       "bundle": {
-        "checksum": "c141a31688d6f65741f837ff72ee5e50e55d414b3a2953802b1b1929d8684a07",
-        "size": 121772371
+        "checksum": "b02863af557379fdc924d8daf2e740f5892316620015563c07545a459b5316a3",
+        "size": 123328688
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "6e2c9fb67e81932a0ec2255dbdc3e975035ba3dc2bc091de44186330662df54c",
-      "size": 129336341,
+      "checksum": "847bd2085b9f6154e76575731a6847a57181779a0240357bb44eb0f85bb33f2a",
+      "size": 130960858,
       "bundle": {
-        "checksum": "5cca01867d63d5ddd68c1d5e3c24e26b936fa523801e4ebf48de19ae0c6e013e",
-        "size": 129358594
+        "checksum": "ec1b97edc24ed9bbd8de4103800f4fdd537ca875baf9edadb40f54f0b30067c3",
+        "size": 130929877
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "c92f528d76713f97e5c7f443fc2459670a833182cb4314575ec939dadb4c77b5",
-      "size": 133012109
+      "checksum": "d5ffa30ef2d305feb76882125a7d2ed4524baf08843ebd21f4bff0409b2c62e9",
+      "size": 134191549
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "10f24c9cfcbf3c586e6d281815dce9b561eb8acc6b8c0f26b8f0af5e56fa7605",
-      "size": 134447231
+      "checksum": "e5e52a50cfab8a3573a4896846f499488d822b34e89a4994d8bc990aaf2846c4",
+      "size": 135606178
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "a8b32e3e4846288d0c43221093c7c91f602f0e9bdaf5a1e639e61c641218d81f",
-      "size": 127180557
+      "checksum": "87340678a8ca6d91433c34f49f4faf928d046215430ee3dca36ab35bdd1d637a",
+      "size": 128354650
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "b785427a8c4085109ed7f7f30df4d4cf4882585721dd158a658d50d6774d4ab7",
-      "size": 128674948
+      "checksum": "8fb4d07be545837340ed4467bb0c18e52df9f7aabaad92b7d7a95dcf87d139f1",
+      "size": 129858173
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "23e64dd91c09d522eb3571647e27efc40c174865ab5aa532d070d2ccb026c9a6",
-      "size": 136951682
+      "checksum": "f53f110ce875a7797a57a24af65d64c561e4be137f847ff51b6b919d144752ef",
+      "size": 138137111
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "5ee58c8bfe08c790d5d249a1121cb44ab8efe195535ac016e4a6b543850b873e",
-      "size": 130822681
+      "checksum": "cc16ae17898d1394b5d6afaa7a058e9a0c63bb2cb4a7af34aa0f39a94ffa43dc",
+      "size": 131994329
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.294",
       "0.3.295",
       "0.3.296",
       "0.3.299",
@@ -84,7 +83,8 @@
       "0.3.324",
       "0.3.325",
       "0.3.326",
-      "0.3.327"
+      "0.3.327",
+      "0.3.328"
     ],
     "harnessSchema": 1
   }
