From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.285 -> 2.1.286
Date: Thu, 01 Oct 2026 05:50:16 +0000
Message-ID: <568898.patch.a5646d653619@nixpkgs.nixlore.dev>
In-Reply-To: <568898@nixpkgs.nixlore.dev>
References: <568898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568898/commits/a5646d653619e73dd7874363df45bd540f003b8b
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
index 8cc26bf6d62a..cd7d30b4d72d 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,61 @@
 {
-  "version": "2.1.285",
+  "version": "2.1.286",
   "manifestSignatureEnforcement": "flag",
-  "commit": "afb212976052ab038df25d5e871f6c049e094d3b",
-  "modsCommit": "dec92bc87ab6fe9c7be0fcba1f97966f902dd243",
-  "buildDate": "2026-09-29T01:46:59Z",
+  "commit": "f344a08993bbba4fc1ea9b295245324610f02c58",
+  "modsCommit": "732e167ee9d71296b4b63d6f529ac1334513826a",
+  "buildDate": "2026-09-30T15:57:03Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "37ef7ca4ef6486c44b8f88b41af4f269ba8322c7dd8a62261e54e3271f56a6a0",
-      "size": 74510936,
+      "checksum": "b1be27fbd8fe95bef2418c09f60a307f91c8631dc444fe9a828a7ed2520e45b5",
+      "size": 75060478,
       "bundle": {
-        "checksum": "c793e6a936a0afe77ee4b0b36abb463e7a54c696cf6f27ef3aa10e2ead33f806",
-        "size": 74521855
+        "checksum": "f2326db618029608409be774a5f4d5fde8a032d319d6aa58c3043afda393dd96",
+        "size": 75074255
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "cd31b4ba8368bac728fdf75de6654df8f47d2023cd3cd16da49b429ae4d24648",
-      "size": 78669066,
+      "checksum": "e2bbc2a329924533319d0eb4f5a33e2488ce921f60329ab333bca10b0e4c02f2",
+      "size": 79220957,
       "bundle": {
-        "checksum": "59130413242ea7f3290ac59919cf9586473d8bc9837fc4928c204ae30b83cc12",
-        "size": 78670967
+        "checksum": "fda00b160da41c43716c36fbd4f21729108f898911eea5ede701b10305bca5eb",
+        "size": 79224277
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "df8bb286ad870d8db316fc6c8b34932598c1127d14f739d1fc995610204eb4d2",
-      "size": 83619189
+      "checksum": "fb24324439bcca9575083f06af6a351a7f9f25066fcf370372b5e829287ef1ee",
+      "size": 84176167
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "e88a8b40ed5a7e9213bf5047f5b12c360c33387b1bc36cf79ddbff0a3a40121c",
-      "size": 84348572
+      "checksum": "a14d80443473126e40cbc50eb78899f43e8f4d4336095863f8089a6b9ca02a97",
+      "size": 84909116
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "1e86f455cbd30439ec4a4a38768e2d84e5be327827e2ec7f5c9c87b04b8f53ab",
-      "size": 82026156
+      "checksum": "e86dc4ad41e7e0af1b2cdadcd9b850acb4aed8f141bddce754f29091e59cf250",
+      "size": 82570865
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "c436b04d973f0db928dd2321f34206de90a48e6a23aa486a6b69e5cac574d5b1",
-      "size": 82790392
+      "checksum": "b79ed7738c8eb72812d89d2d4032fe4196cf19dac067ee8e724d4f892350c710",
+      "size": 83360753
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "5004d3bee5263ee011dcffcc28c837e40989808301f0b8bf64c3aa3d9b0ab8f1",
-      "size": 86659568
+      "checksum": "635c1867224abd72c010948307b6dd871c64837dada77e67d98ed850408198bf",
+      "size": 87205724
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "7067da6d07b9d78d2a75ae40f53c5764066953a853b83b8c1053dc35a9a6b323",
-      "size": 82994951
+      "checksum": "f485b6b45317d01eb9c6cb3f62c66520aaa87f3e0f7c729ece129b832c211cbc",
+      "size": 83529567
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.245",
       "0.3.246",
       "0.3.247",
       "0.3.248",
@@ -85,7 +84,8 @@
       "0.3.278",
       "0.3.280",
       "0.3.281",
-      "0.3.282"
+      "0.3.282",
+      "0.3.285"
     ],
     "harnessSchema": 1
   }
