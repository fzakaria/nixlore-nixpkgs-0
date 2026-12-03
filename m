From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.334 -> 2.1.335
Date: Thu, 03 Dec 2026 19:10:49 +0000
Message-ID: <597173.patch.b7301144bf49@nixpkgs.nixlore.dev>
In-Reply-To: <597173@nixpkgs.nixlore.dev>
References: <597173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597173/commits/b7301144bf49b51b0bb2bd51372c3776d259c42c
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 040aec39da16..22667c987140 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.334",
+  "version": "2.1.335",
   "manifestSignatureEnforcement": "flag",
-  "commit": "7b0da60fc41d82a38e723aa53bafa6bb7905e1e3",
-  "buildDate": "2026-12-01T17:40:21Z",
+  "commit": "fe3dd25ac08756325bbf665f90ef57876334df49",
+  "buildDate": "2026-12-02T20:57:21Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "b1b0a7005a87bc0f46fa6d7f2a80d6b827463e8eaae341fc07163586f5d6ddf9",
-      "size": 136564596,
+      "checksum": "8b8c1ed2c31b2343edf17f55f2edf7c41185006456d36cb83430a043e9bf1625",
+      "size": 137359771,
       "bundle": {
-        "checksum": "0a42002829efd9681db696a3e064ee52098042c4734bdffc3aac7aaf390feee7",
-        "size": 136595910
+        "checksum": "b86f1352acdc2fe831f7b57c7d8cf95996dcf2e7dbdde70b618c116fb778c181",
+        "size": 137375653
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "83c5f6b3c41d2bfc2e10808918ffd39d3b765c19964f595c0d85f50f71a120cb",
-      "size": 144670874,
+      "checksum": "02002cbeee57591edc53077e9303b93584f2fde531b84fa5ce1c3fd038baf567",
+      "size": 145434535,
       "bundle": {
-        "checksum": "295da1c0c7907aeb633a837fc593e78272fd4ce46175d07baefbeb70178d3388",
-        "size": 144675158
+        "checksum": "9ad37478a307f8a578b87cd94fe931d49d49652f8e19f948d91dd81cfac52360",
+        "size": 145449239
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "35f12a8209b1e961e9517f080ac2bb2b182c9f22c73c4e558fb9c63a1df4a44c",
-      "size": 145103153
+      "checksum": "5a180a546560a4707e0c8a3093a80aad811d0c921343a03b5e5ac33e36845a8f",
+      "size": 145837872
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "6e9a33ea03db155d11eeb65ce30ae18067247dc47115499cbc1c3fd769759b35",
-      "size": 148325143
+      "checksum": "e72c0f72b1e357de364e312490db555d1b82818cdbe7304842b9ebdb8d92143c",
+      "size": 149083026
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "ff054dc3eefc0342cba48c0f7cd464538bac9881ae4053f6128cb98e80d9769e",
-      "size": 139325740
+      "checksum": "74ff3ae848af72139e87dcd08a643bf8355b3c0a52e2ab33b1f0fa7a9478115b",
+      "size": 140096710
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "20b014773e493230226e0b4f542c5710e30897f077c432872d0edea68a3241c3",
-      "size": 142114490
+      "checksum": "46f5ae50264343e48e9fa3536639cf81e7b5f1f8152a606c5072aca1c201db03",
+      "size": 142848888
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "1e0f0968ccce1f176eb083546454e3d9259ad0c8f24d218982a211851a0c8a21",
-      "size": 150220934
+      "checksum": "b4d854cb6e07653fc991876cd5af2fbf848ffdc2a6e1fea49672671a3c5af550",
+      "size": 150971625
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "20cea3e38a6c0a47fb18030dfc8d33eec5d939b54d6fc0d82304b97f8e3aa241",
-      "size": 145768232
+      "checksum": "9277396edd22b85040a1d89de29213fce0ae957e4866bd731b0f78a8ca26d0b7",
+      "size": 146532124
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.302",
       "0.3.303",
       "0.3.304",
       "0.3.305",
@@ -84,7 +83,8 @@
       "0.3.330",
       "0.3.331",
       "0.3.332",
-      "0.3.333"
+      "0.3.333",
+      "0.3.334"
     ],
     "harnessSchema": 1
   }
