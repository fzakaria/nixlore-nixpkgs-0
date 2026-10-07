From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.291 -> 2.1.292
Date: Wed, 07 Oct 2026 05:46:40 +0000
Message-ID: <571186.patch.7017219973bc@nixpkgs.nixlore.dev>
In-Reply-To: <571186@nixpkgs.nixlore.dev>
References: <571186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571186/commits/7017219973bcbe11c1aebaf48f1ec80212e09428
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index a79f4be55cc6..bb59df14715c 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,57 +1,57 @@
 {
-  "version": "2.1.291",
+  "version": "2.1.292",
   "manifestSignatureEnforcement": "flag",
-  "commit": "f7d32cfe47f735a7e70c5cce1ff6044b24692b4c",
-  "modsCommit": "2bfb629dfaff0c8318047a4beb93cf1dc5b58b18",
-  "buildDate": "2026-10-06T02:42:33Z",
+  "commit": "37832d0b7cad7b40bac7c82dff58629313913edf",
+  "modsCommit": "8e60c4cac989c0e0cc6d2c49407a5c67f5a4a8e6",
+  "buildDate": "2026-10-06T05:44:47Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "2f750a99ce662a1f5d586a88e1a13463c9e88ae9e55a492878a82e46685414f5",
-      "size": 77709814,
+      "checksum": "dfabaa49a309abe3229719ecfaf41d557c831168b2b642cf2c24e7ab0fc40291",
+      "size": 78320219,
       "bundle": {
-        "checksum": "614337527cc1322f79021a909803906aace475a013b14cf2924012e6bb40a6bb",
-        "size": 77720906
+        "checksum": "29f45ff68babc471f404a9dbcd4ac9e380d8cdc0f0abdb4372227f0c7ee969b1",
+        "size": 78334565
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "91e8b3e811cbd1c95ce848e2e7067c686a5c27b98f3594b21c9de3159a2e73d0",
-      "size": 81924067,
+      "checksum": "e05d438fc6fd2b2a955f4aa5520dae8dda26b148fa56fd12b3ce8d0cadf1a4ce",
+      "size": 82549522,
       "bundle": {
-        "checksum": "8bef52ddf0dc51d08e1c3cb594671324edb9398da35c83d8a6bb84f6de6a5a0e",
-        "size": 81922297
+        "checksum": "ded81c8b0a9cd7278993a4c8549798017bd1ccdf33e4f9e87ecd1eb4eda4e966",
+        "size": 82552065
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "1516c691c7ca10ca0a09d00160c006dfdb1f44263c928e6e4360363717de03f6",
-      "size": 86807536
+      "checksum": "e5e4c92326001ce91eeed9cdf165faec2932459d6863a9e087e2649536a9220b",
+      "size": 87405964
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "659b2a4f57441eae2bad4e1ee67f93c26fe630863683463f48c7000ebeda8372",
-      "size": 87530446
+      "checksum": "28509427a53a5c15bd94d022d39013cc4b867a8e6305497f48162dcf91576326",
+      "size": 88133859
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "1375f3eb6216e3135bc74246fc8302d3f717792a587196bfca52b78408c4df83",
-      "size": 85206110
+      "checksum": "d23939bd282dc1179756023edac02080b91e36c28d7ebd9b4ed360e8bd97fd12",
+      "size": 85801900
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "e3c4559aeed8bfbd665c769dabc04d6b6fa54ec704db80f36153b9272bd63236",
-      "size": 85976967
+      "checksum": "3d5c168338a902acb2fd717fe1a15af658df0da389e1e1aa0273358702fd6ce4",
+      "size": 86587113
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "693ddb8ce8ddaf9f1514c394d7997d2b6d02037e41960ff6864b83b0428b71fd",
-      "size": 89823809
+      "checksum": "79f8686565d0b5abf02e19f0ae07d7de2a5ba2ed6837bc0711a7938dab8565b9",
+      "size": 90444996
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "661f032008df3727922f7087ef08900d4d5728a14544316d1e68ee43e74c339d",
-      "size": 86165279
+      "checksum": "e2bfc2a02b4ddac855fe62598be44d50384d71cecbea53f71df62fabccc1b14a",
+      "size": 86774574
     }
   },
   "sdkCompat": {
