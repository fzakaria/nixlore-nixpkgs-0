From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.299 -> 2.1.300
Date: Thu, 15 Oct 2026 05:50:06 +0000
Message-ID: <574261.patch.be0d2d49af86@nixpkgs.nixlore.dev>
In-Reply-To: <574261@nixpkgs.nixlore.dev>
References: <574261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574261/commits/be0d2d49af86443a03339e1ccd75c567df9362d4
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 47 +++++++++----------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index f8907a59afa5..81a6f3008136 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.299",
+  "version": "2.1.300",
   "manifestSignatureEnforcement": "flag",
-  "commit": "c416f56ec7eca27e49747c35af51d5c92c856ba1",
-  "buildDate": "2026-10-13T22:06:14Z",
+  "commit": "c6733ae1276880507ca0c5b053ae18fb0df090d6",
+  "buildDate": "2026-10-14T13:31:05Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "b510036268e62391c50f72c846319325958289283ee2dcc2b93c48f6f3c1d0ab",
-      "size": 83064935,
+      "checksum": "5f19cc8fef7b1387f4b71691213b5aadc62d9157a78014287f3002ce8642cc23",
+      "size": 83582341,
       "bundle": {
-        "checksum": "4fa9694b79752a9a7e755eefa26978f0645aacfc39556267795fe45b6aa9f8fc",
-        "size": 83068622
+        "checksum": "f53c2f9a3934eeebf8b7c86990e2c08b9ec046623941daea91d80a1f58a5d197",
+        "size": 83578473
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "47d60e863db060992020f1b6add9b1342cf1808248239e920fb29a7a136cd1f6",
-      "size": 87828689,
+      "checksum": "0bf82ce30e45f97b271db94af3a6877b72f658f570cea4dfac66741708a7737d",
+      "size": 88318346,
       "bundle": {
-        "checksum": "d55abe38f7972556711bb138728a10cd4e9544cbacf0ec95f13de063debdf17b",
-        "size": 87803040
+        "checksum": "5e4397e2736e9b9e40de94251d9c621e4fe8bcfc460dec98312090002db750f3",
+        "size": 88323146
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "c9c8b11eb1d5bfad71820e6bf39254b75bd75c95f9e2921332526c60fcb32587",
-      "size": 92333403
+      "checksum": "1f87b1a7838056aaf69c2b819c0b6b118ac713e0e2ba6c0a768aa531c7c5e8d0",
+      "size": 92840828
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "20ca25213130255bacdcae3ed5df3fc99e1d8e86cdf46e9188b7ff9c1b478fa4",
-      "size": 93164406
+      "checksum": "ca1608ae4e85017c5408c85a3778410add7dd796324acfd0eef3ad707268d5d6",
+      "size": 93676652
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "8aedb90a7351fba268cc3c4aaaa585d43def1a6076fcca37a37859fabc48a8ee",
-      "size": 90689368
+      "checksum": "f006bb2458db1d50c5c956b47864bc708823c132345d94dd8a10e8d5e0b2ffd8",
+      "size": 91194411
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "61255662f269895254de0b696558d0132e992ab868d1ea185fe07217bfd6d985",
-      "size": 91585340
+      "checksum": "0f5c6b4abe1d772642f85d52a4a05c79bbe7fd83bd0a551d1d0cfabbcc30ef53",
+      "size": 92091262
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "f0584be0fbaf0853072de7b532e6c4078f5d2c38ea70a4c711032408a78edd8a",
-      "size": 95700039
+      "checksum": "78ed93dd777f073ef3a5961457775091d152d17c65823c40a86fc9bf55cb113a",
+      "size": 96203531
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "e40a912906de9dff61624b5d36a66c65e32a67d1603cc8a0174d887721bf1fed",
-      "size": 91644699
+      "checksum": "ca0cb24c68d402e8b3caa7a0daa38992cec05ac1076a4ebf709983aa608bb665",
+      "size": 92145199
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.266",
       "0.3.267",
       "0.3.268",
       "0.3.269",
