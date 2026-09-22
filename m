From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.278 -> 2.1.280
Date: Tue, 22 Sep 2026 17:07:36 +0000
Message-ID: <565929.patch.5ee9f0ecf9ea@nixpkgs.nixlore.dev>
In-Reply-To: <565929@nixpkgs.nixlore.dev>
References: <565929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565929/commits/5ee9f0ecf9ea4ef788544118d184a5d37baf5eee
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 611f0c35c996..bf3dbd2b56af 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,61 @@
 {
-  "version": "2.1.278",
+  "version": "2.1.280",
   "manifestSignatureEnforcement": "flag",
-  "commit": "809c980662e3525645594dc8b74f78c38a348db1",
-  "modsCommit": "31a3b00bef145a0393d9dbf840a98674fec07712",
-  "buildDate": "2026-09-19T01:23:12Z",
+  "commit": "80abbfe7d7232280011ff01a21ae3338f4c6e372",
+  "modsCommit": "8187baaaafb3a9ada02d3d6fb4e8d68587aef6b0",
+  "buildDate": "2026-09-21T20:56:45Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "dba9162d25e74c59ad72c9df72f80cbc42ecc984137effc095d3efc6cdba5688",
-      "size": 71680385,
+      "checksum": "214fafd9d60bc0397cb68747b765ab752be4b53303c176ad885c4cafbe30826f",
+      "size": 72900982,
       "bundle": {
-        "checksum": "1d99d25dd40f9e4fa26d51f243d5537fe72ee105506bf7ab2473da247e81c383",
-        "size": 71682327
+        "checksum": "5882f558c44d569dd35047588143a536711d4e415bebf94da1543a25e5bc5898",
+        "size": 72903461
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "b4b9893caa7e2a03603f957fcfeb796e44adfdb205e65e58600c096aedb92bc9",
-      "size": 75875517,
+      "checksum": "2b5ca074d02ea5dd507db0a90ba55847e297061ca3e987ddc49ea89ae0ff2e7e",
+      "size": 77008555,
       "bundle": {
-        "checksum": "35afa32d1b9bac1ff525a97666955450381cd0221d536d16cffcc9dd353f5012",
-        "size": 75883179
+        "checksum": "bf78bfd5af2400f39d21378198f689c3856d7a11aeb9919b012f27143e946cbf",
+        "size": 77013965
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "4b758a132d4e52d5580ff13d127f3b21aac02c780cbf8803485ab2b5a14dff1b",
-      "size": 80854910
+      "checksum": "6a01f30418f35122a672ccf74bed64aba5119ad47c71548a3b447cc9fec48c81",
+      "size": 82030081
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "5f5db204251b8457ac68b2004ed140a50c8feea62e5246cc28cde8d04ad760cb",
-      "size": 81468815
+      "checksum": "27910e2ae704d8f2e8024897d8fdf1e7710807baf4f6982c0e3797c058315384",
+      "size": 82761570
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "d23b5988351582876f3b560b75db3f838af4361358e1268ea254b43eebd745af",
-      "size": 79306049
+      "checksum": "32dbe8a94da9689791688e0febfb88c39897ad67f055853e7ae1b6d11c4b4e39",
+      "size": 80444179
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "c02648026dd185b43a34baa0c4668fdd1d8e4a8a7ebfcc1132ffce836b95e0b0",
-      "size": 79966866
+      "checksum": "2b2e206987e357997bf5c06baf697379b5980a7cc6f1462ca70a6757ece58890",
+      "size": 81193598
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "29d81b3f574221ca5e354186e31297923b412b06c6d93ff96b75dbd5fb3809e4",
-      "size": 83867525
+      "checksum": "cb50dbe5b595b52925d753b10d5907748a4137e7f0bff84d03ea60cd9a28eaf9",
+      "size": 85069447
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "35b0714245e6a9f659af91725ea9e65fa215f87822ee7ec3520aabc6a0a28e45",
-      "size": 80611186
+      "checksum": "705dccf9d924d471e32efa19157283da2cdd0b8cfc71d7e0a9e3ec4d13ac381b",
+      "size": 81530251
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.239",
       "0.3.240",
       "0.3.241",
       "0.3.242",
@@ -85,7 +84,8 @@
       "0.3.274",
       "0.3.275",
       "0.3.276",
-      "0.3.277"
+      "0.3.277",
+      "0.3.278"
     ],
     "harnessSchema": 1
   }
