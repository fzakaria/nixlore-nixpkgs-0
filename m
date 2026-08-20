From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.235 -> 2.1.237
Date: Thu, 20 Aug 2026 07:20:56 +0000
Message-ID: <554617.patch.a53ab8a929e8@nixpkgs.nixlore.dev>
In-Reply-To: <554617@nixpkgs.nixlore.dev>
References: <554617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554617/commits/a53ab8a929e899b4d61618c27f2204a56efca602
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-code/manifest.json | 40 +++++++++++------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index 37bb7c0c532c..94d38f04a763 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,53 +1,51 @@
 {
-  "version": "2.1.235",
-  "commit": "ba01fa45e3d1d888c1c23caed775ddd06192448b",
-  "buildDate": "2026-08-18T01:48:25Z",
+  "version": "2.1.237",
+  "commit": "45590910f0b746ddad3fe7d8135c5c29b33ccf88",
+  "buildDate": "2026-08-19T22:55:17Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "83b8f806f6f2eea316cfe246628e6c23374711d868f1fd0409db551b877b7748",
-      "size": 313334608
+      "checksum": "338901351d4ff17495738c67fc3e12a32c1b506738ac5e012eb782d3d8b5be43",
+      "size": 317110288
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "325a2dbc166ba8361a913ce588dce4a236789502060239acea52072bb51a54f1",
-      "size": 321995248
+      "checksum": "9f00789754a7b95febc6d4e37a3b6523d4d9c4c2333a2ce4bd596ad82186224e",
+      "size": 325793008
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "cff9592faa292db0f6ac21874f151b8c3d44e23bf0ab9fd1bcca95edc3469549",
-      "size": 328063208
+      "checksum": "a701cfb6bb4703abc6f3ce47508c878ca8158ebdbeacd5c35c7d510c7bc70177",
+      "size": 331864296
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "bfcf0ae2dbf94b2b6a106074aabf3938b9a10889c3b678e4cb5a00c03274d5d5",
-      "size": 330946864
+      "checksum": "73975167f0108693cf6fd6614994781657ebb8456ebef5d247458734abfb3916",
+      "size": 334715184
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "c852a47a50db72560a779240a0a9b86ef38cc1453ab5268228f6519e0eb231de",
-      "size": 321208088
+      "checksum": "60d832e81dd5076333e9f91286f660f2aaacc630079863599555caa8fe134eba",
+      "size": 325009176
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "6aae801d8f9d31d372e2152cab17d582941d94be03cfcd63328bb4436f0e0385",
-      "size": 325074912
+      "checksum": "b2c81ba8f2b0086b2536a56bf074bbf643043c2bd1aeea6ac8905709ae296168",
+      "size": 328843232
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "6786fa5d75a64260de09a3b5f88cd4644dc4292e45a38a4df93dc7eb4d0df3fb",
-      "size": 326528672
+      "checksum": "406167231b3636e55a01d0ce93567256c61e7973489e645883302f14808ae668",
+      "size": 330167456
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "8709594f6daebfef9a03ab56401600cfd1d0a980c640daf30d6de6f7cf3f42fe",
-      "size": 314428576
+      "checksum": "35978113ca98721cbf14c3abac90482d467419b9669d849c89d91c5664a5f95d",
+      "size": 318066848
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.197",
-      "0.3.198",
       "0.3.199",
       "0.3.200",
       "0.3.201",
