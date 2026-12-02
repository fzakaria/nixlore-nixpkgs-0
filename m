From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.333 -> 2.1.334
Date: Wed, 02 Dec 2026 06:43:14 +0000
Message-ID: <596450.patch.65aef2135ee4@nixpkgs.nixlore.dev>
In-Reply-To: <596450@nixpkgs.nixlore.dev>
References: <596450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596450/commits/65aef2135ee479f12346f6a481197bd278796a0f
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
index efb5786d4690..040aec39da16 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.333",
+  "version": "2.1.334",
   "manifestSignatureEnforcement": "flag",
-  "commit": "33658db2733e999325ea930e35305517bd435b9f",
-  "buildDate": "2026-11-30T17:42:26Z",
+  "commit": "7b0da60fc41d82a38e723aa53bafa6bb7905e1e3",
+  "buildDate": "2026-12-01T17:40:21Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "193e8ec63a682b58e829a75a1db02d1df49ae80ec4cca684f8e1ad324d120dd4",
-      "size": 135801007,
+      "checksum": "b1b0a7005a87bc0f46fa6d7f2a80d6b827463e8eaae341fc07163586f5d6ddf9",
+      "size": 136564596,
       "bundle": {
-        "checksum": "875d9904cb1de6298c6c90cf3ce88ae620f297828f3b4ee578171dd65d2d720c",
-        "size": 135784310
+        "checksum": "0a42002829efd9681db696a3e064ee52098042c4734bdffc3aac7aaf390feee7",
+        "size": 136595910
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "1938247fbf7e01038189aecf6ccf049c5f810897fbe3a8b4e5ec95ea77d8910f",
-      "size": 143844800,
+      "checksum": "83c5f6b3c41d2bfc2e10808918ffd39d3b765c19964f595c0d85f50f71a120cb",
+      "size": 144670874,
       "bundle": {
-        "checksum": "11e1e14e0f9e41a840d2c1021d96572301f42ef557a11943ee9ca5e3dd873bdd",
-        "size": 143837714
+        "checksum": "295da1c0c7907aeb633a837fc593e78272fd4ce46175d07baefbeb70178d3388",
+        "size": 144675158
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "1034cd037c9f5450999888e09058e31418b9a4df141a937224b82b69d188f448",
-      "size": 144319159
+      "checksum": "35f12a8209b1e961e9517f080ac2bb2b182c9f22c73c4e558fb9c63a1df4a44c",
+      "size": 145103153
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "016e97d633063573c7b8aea756769227eb4e08ec4c1da8bf77ddcd68f37d8c66",
-      "size": 147560369
+      "checksum": "6e9a33ea03db155d11eeb65ce30ae18067247dc47115499cbc1c3fd769759b35",
+      "size": 148325143
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "101cd4f85122c625a797874cbab2cf1a0fcf08194f34dd1c3cb45540725a4c33",
-      "size": 138538754
+      "checksum": "ff054dc3eefc0342cba48c0f7cd464538bac9881ae4053f6128cb98e80d9769e",
+      "size": 139325740
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "3db05a0121b11839c3fb9b89ed4e47cdab2f579a6ffaab815503531ffd576a12",
-      "size": 141335673
+      "checksum": "20b014773e493230226e0b4f542c5710e30897f077c432872d0edea68a3241c3",
+      "size": 142114490
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "6fa833ad9dd75db9d2d85b4e4ebbf6ce56e3041293f8a6ca0b5879a1f6a83b2d",
-      "size": 149423535
+      "checksum": "1e0f0968ccce1f176eb083546454e3d9259ad0c8f24d218982a211851a0c8a21",
+      "size": 150220934
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "9f13cc97c0248ef29855fb244ae6e0d4fac97222431859c44dddb294287e3b6c",
-      "size": 144992448
+      "checksum": "20cea3e38a6c0a47fb18030dfc8d33eec5d939b54d6fc0d82304b97f8e3aa241",
+      "size": 145768232
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.301",
       "0.3.302",
       "0.3.303",
       "0.3.304",
@@ -84,7 +83,8 @@
       "0.3.329",
       "0.3.330",
       "0.3.331",
-      "0.3.332"
+      "0.3.332",
+      "0.3.333"
     ],
     "harnessSchema": 1
   }
