From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.234 -> 2.1.235
Date: Wed, 19 Aug 2026 05:50:14 +0000
Message-ID: <554192.patch.a4693e260b55@nixpkgs.nixlore.dev>
In-Reply-To: <554192@nixpkgs.nixlore.dev>
References: <554192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554192/commits/a4693e260b55cd08d8670dba897babcd3e5a200e
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-code/manifest.json | 39 +++++++++++------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index 9d8d4e48eea8..37bb7c0c532c 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,52 +1,51 @@
 {
-  "version": "2.1.234",
-  "commit": "7215ba60b06dff03b3e75825084c7038a013d0b0",
-  "buildDate": "2026-08-17T01:50:17Z",
+  "version": "2.1.235",
+  "commit": "ba01fa45e3d1d888c1c23caed775ddd06192448b",
+  "buildDate": "2026-08-18T01:48:25Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "08d8700313697cbe730a25420c908a299ce52d56f0eb2cf4fac94cab5109bc57",
-      "size": 310740672
+      "checksum": "83b8f806f6f2eea316cfe246628e6c23374711d868f1fd0409db551b877b7748",
+      "size": 313334608
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "1a7b2e8948609f1f732a6498cd17b805b5c5187d74a99adc61ebaa5a29efc34c",
-      "size": 319452208
+      "checksum": "325a2dbc166ba8361a913ce588dce4a236789502060239acea52072bb51a54f1",
+      "size": 321995248
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "24adda673591cd8345b03ec8245915bb151a259a1ebc3ef23649b57ba944aaa2",
-      "size": 325507304
+      "checksum": "cff9592faa292db0f6ac21874f151b8c3d44e23bf0ab9fd1bcca95edc3469549",
+      "size": 328063208
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "3473601ea695d5bf769c5b202844d4cb4fbf723ae995450fcb6973204775c84a",
-      "size": 328358192
+      "checksum": "bfcf0ae2dbf94b2b6a106074aabf3938b9a10889c3b678e4cb5a00c03274d5d5",
+      "size": 330946864
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "3d458e3709a4373fb62f799c1d421e8fd2dd1cfcbf3d608157c15cddd11715fb",
-      "size": 318652008
+      "checksum": "c852a47a50db72560a779240a0a9b86ef38cc1453ab5268228f6519e0eb231de",
+      "size": 321208088
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "408a059131b70cf51e01e2d19fbc340eafcbcfe1c99b49a08e6f8bd375326e71",
-      "size": 322486056
+      "checksum": "6aae801d8f9d31d372e2152cab17d582941d94be03cfcd63328bb4436f0e0385",
+      "size": 325074912
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "3f877e78543e2cb4daad61d18f06cc11028f9dffc1afd41ccf1f8f84cf02eb1b",
-      "size": 324028576
+      "checksum": "6786fa5d75a64260de09a3b5f88cd4644dc4292e45a38a4df93dc7eb4d0df3fb",
+      "size": 326528672
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "ed6cc3d0218e4b27f3691e3832837d814a5274b02755c34aedeb74e3db65e8d4",
-      "size": 311927456
+      "checksum": "8709594f6daebfef9a03ab56401600cfd1d0a980c640daf30d6de6f7cf3f42fe",
+      "size": 314428576
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.196",
       "0.3.197",
       "0.3.198",
       "0.3.199",
