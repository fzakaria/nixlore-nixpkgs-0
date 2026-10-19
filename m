From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: 2.1.302 -> 2.1.303
Date: Mon, 19 Oct 2026 05:41:57 +0000
Message-ID: <575849.patch.8ad503e1c10d@nixpkgs.nixlore.dev>
In-Reply-To: <575849@nixpkgs.nixlore.dev>
References: <575849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575849/commits/8ad503e1c10db0a0ec6de8f83ce2d4ee62ebdee9
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 2e8e7e47fd69..5d89af62101c 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,61 +1,60 @@
 {
-  "version": "2.1.302",
+  "version": "2.1.303",
   "manifestSignatureEnforcement": "flag",
-  "commit": "2ef144e6f98c1c99d082b735e4b38f50e3391e55",
-  "buildDate": "2026-10-16T16:15:48Z",
+  "commit": "07df2aedd2d01d2f60907b8404acbda187b04072",
+  "buildDate": "2026-10-18T20:41:39Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "cd34fe7fa647e175e049207d2175fb0c3e19cc32f64f2a5be91114eca0903d15",
-      "size": 90561795,
+      "checksum": "482aa490dc1e0328bee10a163bef7f59c7c72e14de7535696b5bd3aec0089f7d",
+      "size": 90574412,
       "bundle": {
-        "checksum": "20e550b290f73162a9263a07ad463304561df6446ca09bb3aa3d3bcd6ab46f02",
-        "size": 90576888
+        "checksum": "717f3621312385ad819e41bbbe799746d20fb11b1131b60bb76f6b6a7ce2213b",
+        "size": 90574346
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "640a8e2576fa47ad5c702d4f75db945aca9d4a1ee98c8d3f325b185a03afdf25",
-      "size": 95931134,
+      "checksum": "ee148df1424b5422ad6d348be31f084d467b74cf1fdb564e4f9ec783f6fbe075",
+      "size": 95935669,
       "bundle": {
-        "checksum": "25980967e507c4cee357ad9a6c3b5cd8e9ceb16068c2be60099b250415f8824b",
-        "size": 95922840
+        "checksum": "efc534c2a8f942ba4c8465fb30c33dab40df443485585fa7fd6b4d43f1813a16",
+        "size": 95934536
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "d793e58a7006b552f68bcd28ff3b4dc724a73cd6a4edce552eb53ebd655fd930",
-      "size": 99876758
+      "checksum": "4a8c0d2e0ab4f31d2b3e1dc136cec6cd4ef10c1c34897cabdece8570a488d2c4",
+      "size": 99886710
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "2fd53245a9669ae0f826f1c4cee2e82e07f62b181b13f63b8f26c4be7cf2a4ec",
-      "size": 100901808
+      "checksum": "b00b9295b825169975983c9e1cd3eb2dbbc9c95827fa8b377a0bef0bb8b471a8",
+      "size": 100914179
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "1c6f052247dc9b401992c3308e1230fcb30e3e6b7cdbedd9146bd9accb8dbb2c",
-      "size": 98260253
+      "checksum": "6ff844ea7e3ffd18ef40097f1a6bdfcfa4f2b3c77b4133e75e8084ebb08c838c",
+      "size": 98261979
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "f78de5ef1384230c7d42cc1ce07dc784c6b7cc500333ca0d5571def22d4b78f5",
-      "size": 99320997
+      "checksum": "d77f7bb92a08a9e8c5c84bfe021e415b85a1caaae7b83568b0b4b418c06559fa",
+      "size": 99329421
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "4e51cbd729bdf36e0d2223c6a3f7eb2eca85bab1963df2823368463b0ceb35d6",
-      "size": 103917005
+      "checksum": "45513220216b8e0ba71a6d0be6f6f11538f622460b5c859541bd939ced8e3084",
+      "size": 103919182
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "a98db27f35b62186d9093c34465067cdda3b927f46520627b2588684441ece4c",
-      "size": 99164139
+      "checksum": "58635cd47d379f6ca8a87c0bea5045f883f4d3ecb0a912fa34f4c10ea17da310",
+      "size": 99162904
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.269",
       "0.3.270",
       "0.3.271",
       "0.3.272",
@@ -84,7 +83,8 @@
       "0.3.296",
       "0.3.299",
       "0.3.300",
-      "0.3.301"
+      "0.3.301",
+      "0.3.302"
     ],
     "harnessSchema": 1
   }
