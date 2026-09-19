From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.276 -> 2.1.278
Date: Sat, 19 Sep 2026 07:46:21 +0000
Message-ID: <564811.patch.9782dfc8a208@nixpkgs.nixlore.dev>
In-Reply-To: <564811@nixpkgs.nixlore.dev>
References: <564811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564811/commits/9782dfc8a2087dfababcfbfee51b3bef879ff39c
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 0cd29e38cb4a..611f0c35c996 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,63 +1,61 @@
 {
-  "version": "2.1.276",
+  "version": "2.1.278",
   "manifestSignatureEnforcement": "flag",
-  "commit": "bc0a4292e0472d227ceecb07d892ab1a777a4926",
-  "modsCommit": "68ac8bbf0245b615b41517bf8f2b2f35af1ae31d",
-  "buildDate": "2026-09-18T00:50:49Z",
+  "commit": "809c980662e3525645594dc8b74f78c38a348db1",
+  "modsCommit": "31a3b00bef145a0393d9dbf840a98674fec07712",
+  "buildDate": "2026-09-19T01:23:12Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "c152f199101ffb6a197fa79f3c1617f2e4ad72d9dd4ccef36559696bc6fbbf60",
-      "size": 71019331,
+      "checksum": "dba9162d25e74c59ad72c9df72f80cbc42ecc984137effc095d3efc6cdba5688",
+      "size": 71680385,
       "bundle": {
-        "checksum": "38d7c719597489b2b79069161d3b9e93b907f5e44b97cd44e479f0742a9eaa1e",
-        "size": 71024230
+        "checksum": "1d99d25dd40f9e4fa26d51f243d5537fe72ee105506bf7ab2473da247e81c383",
+        "size": 71682327
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "a7c803a21afc1f0e14aac3819de14a031cc259212de04ac14831c2ecac019f5b",
-      "size": 75199422,
+      "checksum": "b4b9893caa7e2a03603f957fcfeb796e44adfdb205e65e58600c096aedb92bc9",
+      "size": 75875517,
       "bundle": {
-        "checksum": "49e425e56529477345458b2ed194eeddb24f9af457ae48e0a5895669343a3b62",
-        "size": 75199821
+        "checksum": "35afa32d1b9bac1ff525a97666955450381cd0221d536d16cffcc9dd353f5012",
+        "size": 75883179
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "2e0040597f5723fdc0608d11f84674e734a3bae0a3b23b7a0712c99e0d5fb5d8",
-      "size": 80195460
+      "checksum": "4b758a132d4e52d5580ff13d127f3b21aac02c780cbf8803485ab2b5a14dff1b",
+      "size": 80854910
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "0b2e7bfc53a34b64d03af28509f7803623efb02a7be598509981f937fe2849a8",
-      "size": 80820724
+      "checksum": "5f5db204251b8457ac68b2004ed140a50c8feea62e5246cc28cde8d04ad760cb",
+      "size": 81468815
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "660a62b76eac08fcc1c86ac0450f9a3689c80af4d4da3ed762efde999db7b9c6",
-      "size": 78648975
+      "checksum": "d23b5988351582876f3b560b75db3f838af4361358e1268ea254b43eebd745af",
+      "size": 79306049
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "48e9423690734c4f5718eba6fea0c516bceee0c53b7522ec374aed65556aa082",
-      "size": 79312653
+      "checksum": "c02648026dd185b43a34baa0c4668fdd1d8e4a8a7ebfcc1132ffce836b95e0b0",
+      "size": 79966866
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "497143079a9c781ec15adf8ac682ac8cc4d8db80844ce7051c102c765308526c",
-      "size": 83217487
+      "checksum": "29d81b3f574221ca5e354186e31297923b412b06c6d93ff96b75dbd5fb3809e4",
+      "size": 83867525
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "d805fed8cbe7f1919b8f2b4bcb3718c426dda4ac1b5695555a69d0cc9a6a053a",
-      "size": 79954588
+      "checksum": "35b0714245e6a9f659af91725ea9e65fa215f87822ee7ec3520aabc6a0a28e45",
+      "size": 80611186
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.237",
-      "0.3.238",
       "0.3.239",
       "0.3.240",
       "0.3.241",
@@ -85,7 +83,9 @@
       "0.3.272",
       "0.3.273",
       "0.3.274",
-      "0.3.275"
+      "0.3.275",
+      "0.3.276",
+      "0.3.277"
     ],
     "harnessSchema": 1
   }
