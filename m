From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.334 -> 2.1.336
Date: Fri, 04 Dec 2026 07:02:06 +0000
Message-ID: <597371.patch.9754948bea22@nixpkgs.nixlore.dev>
In-Reply-To: <597371@nixpkgs.nixlore.dev>
References: <597371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597371/commits/9754948bea22dbf712fde61483535109ffd37bd1
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 040aec39da16..faf33fe5c6f7 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,60 @@
 {
-  "version": "2.1.334",
+  "version": "2.1.336",
   "manifestSignatureEnforcement": "flag",
-  "commit": "7b0da60fc41d82a38e723aa53bafa6bb7905e1e3",
-  "buildDate": "2026-12-01T17:40:21Z",
+  "commit": "ad4c1fe6f953ed0356b642591e054354ae63a035",
+  "buildDate": "2026-12-03T16:59:22Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "b1b0a7005a87bc0f46fa6d7f2a80d6b827463e8eaae341fc07163586f5d6ddf9",
-      "size": 136564596,
+      "checksum": "29ccd88501db103f95eaee154d4b59f91d81fbf6a3f37dc4bca7f8f61b9abab9",
+      "size": 139148466,
       "bundle": {
-        "checksum": "0a42002829efd9681db696a3e064ee52098042c4734bdffc3aac7aaf390feee7",
-        "size": 136595910
+        "checksum": "05ae61be7cd06e43e6f0d7b13e5aff8b0c7f9b6c48075f85b2aa9a31db1f9d28",
+        "size": 139167431
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "83c5f6b3c41d2bfc2e10808918ffd39d3b765c19964f595c0d85f50f71a120cb",
-      "size": 144670874,
+      "checksum": "eade11ef9df0d61ea0e4d4b342b6a3b5ec5ea3c9a04435829cbf4a56ed4d9067",
+      "size": 146851023,
       "bundle": {
-        "checksum": "295da1c0c7907aeb633a837fc593e78272fd4ce46175d07baefbeb70178d3388",
-        "size": 144675158
+        "checksum": "9bc9b50c9bb87cb7971b4660738d54201bec11398d42548228d06e2e0b661fbf",
+        "size": 146852741
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "35f12a8209b1e961e9517f080ac2bb2b182c9f22c73c4e558fb9c63a1df4a44c",
-      "size": 145103153
+      "checksum": "2e144d2cc0ed7517747fa28c4f137f0696440ed60b4d46717bc8434b57222d59",
+      "size": 147526216
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "6e9a33ea03db155d11eeb65ce30ae18067247dc47115499cbc1c3fd769759b35",
-      "size": 148325143
+      "checksum": "7acff5087d2b643ad150053fad712be85caa30a09b6f140664a150bdf97e2909",
+      "size": 150738226
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "ff054dc3eefc0342cba48c0f7cd464538bac9881ae4053f6128cb98e80d9769e",
-      "size": 139325740
+      "checksum": "e148e7647ff5dfae778d026e85402f3b8ec2b2e67832ad2b303d781518729f5c",
+      "size": 141315974
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "20b014773e493230226e0b4f542c5710e30897f077c432872d0edea68a3241c3",
-      "size": 142114490
+      "checksum": "f6485daf4df421ef8139a2e5626c15b49de2cbd2a342c39b905ac557e643ff2e",
+      "size": 144135381
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "1e0f0968ccce1f176eb083546454e3d9259ad0c8f24d218982a211851a0c8a21",
-      "size": 150220934
+      "checksum": "d582eebd5769161604befc1dbcce55e4e5d600f9d70659895c16919d9186f599",
+      "size": 132973377
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "20cea3e38a6c0a47fb18030dfc8d33eec5d939b54d6fc0d82304b97f8e3aa241",
-      "size": 145768232
+      "checksum": "2a791539b12632b43d1755ab359317dbcb26ce801427c91a880c7a06ab20167e",
+      "size": 148186140
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.302",
-      "0.3.303",
       "0.3.304",
       "0.3.305",
       "0.3.306",
@@ -84,7 +82,9 @@
       "0.3.330",
       "0.3.331",
       "0.3.332",
-      "0.3.333"
+      "0.3.333",
+      "0.3.334",
+      "0.3.335"
     ],
     "harnessSchema": 1
   }
