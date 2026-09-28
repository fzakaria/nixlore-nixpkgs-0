From: "Marshall Bowers" <git@maxdeviant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.283 -> 2.1.284
Date: Mon, 28 Sep 2026 19:37:32 +0000
Message-ID: <567989.patch.340e3b3d9ab0@nixpkgs.nixlore.dev>
In-Reply-To: <567989@nixpkgs.nixlore.dev>
References: <567989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567989/commits/340e3b3d9ab0bc25225eabe00a1e556db3da2bc7
X-GitHub-Login: maxdeviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/v2.1.284/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index cae90932dfdc..ce86533cf4ec 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,62 +1,61 @@
 {
-  "version": "2.1.283",
+  "version": "2.1.284",
   "manifestSignatureEnforcement": "flag",
-  "commit": "4631ccd7cfe41e69bc72d3b5b9dc7282536e4985",
-  "modsCommit": "684ffc4da0eaaddcafa61842dc719c6a8febc5c2",
-  "buildDate": "2026-09-25T01:40:44Z",
+  "commit": "2b8ce618c24de26410e4bdfc4e1d592accd61f61",
+  "modsCommit": "7779afb12e3635f46f56ec823979d68350ae000b",
+  "buildDate": "2026-09-28T02:38:01Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "485d6883c023368800626e0d1f2e4382c3e1bdc760fae12cb2f6e3054f218eec",
-      "size": 75461598,
+      "checksum": "ed26ee9ccbf05b2dfa3c8abf52348b78b00274304824ad1eeaf9d88366fa70ae",
+      "size": 75450868,
       "bundle": {
-        "checksum": "f22ac793e83fbaa4ec74a1194c98c4f9c8cd808cfa2a238aecb561a342420b3e",
-        "size": 75465975
+        "checksum": "e8e2eb9333a6b949199ceba0bbb203ae7c15822cfb284ffa8998818136cccc83",
+        "size": 75472329
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "2ac2ccd98433c2727de1b7142dd808f355e7764fa573ab891666f496a3a669ee",
-      "size": 79614241,
+      "checksum": "28f05c4cbd49a8192e2ea6535a3bc55c11f6bb8f15d1b5932785291d0eb52d81",
+      "size": 79633391,
       "bundle": {
-        "checksum": "7a9ef7b6b7ccdb343c3c2c160efc1984bda9f9f446bca97603008cfdfe99835f",
-        "size": 79613206
+        "checksum": "f520ee6863b8241cadd4ce746cdd23a54ca66023f7ce26635e74033ad2296d5f",
+        "size": 79631029
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "7ff80952f5cf74fa593432ec19fc7bef1b4461b365092fe2b6c6060d4fbad1ec",
-      "size": 84571156
+      "checksum": "6e31b86de3952594441b4ef91c1f5079c1385b0169a9df351dd2762bb2336d23",
+      "size": 84564981
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "94345861e88be3d67a8393494f98f5b1c67604c14ccd4ef3c7a51e3643fa25eb",
-      "size": 85309419
+      "checksum": "5021d631dacbd516603a779b3cf2463085470417a838b6a0835f77fa44d23f0a",
+      "size": 85305499
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "12ab758aca002744a1364328536d0b30d510707262d9eb116390a14b269a3c79",
-      "size": 82977461
+      "checksum": "6ea61bf336a2f4077313e6d28a527bcb27c197557fdca3236bc2b54fe08afaf7",
+      "size": 82964275
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "118b07bbe50b9ca5ab303ed070fb5d065696c413ae62f9dc1c8f64f2c9d824ec",
-      "size": 83744817
+      "checksum": "f7c3c7007c94943cd2a18d0bfbccf5b1b71e34b2657ba28b60e39e21cced9e73",
+      "size": 83735595
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "b201734251f1d6470a65453192422d1b03d6f3a5c1365b43dc7d2b65cd135233",
-      "size": 87607368
+      "checksum": "43ca996effd9a70a475693a68331f3a943c3e179c4457a23be45c1858e400db8",
+      "size": 87601305
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "302ac016e1f3487b87945596388d38cf9b2974597375ec24447278d5019e7c6e",
-      "size": 83948914
+      "checksum": "4d0079df92f51d3e8caf6ecc9c0dac52201d0e392764e246729b9eb7ee56de14",
+      "size": 83931586
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.243",
       "0.3.245",
       "0.3.246",
       "0.3.247",
@@ -85,7 +84,8 @@
       "0.3.277",
       "0.3.278",
       "0.3.280",
-      "0.3.281"
+      "0.3.281",
+      "0.3.282"
     ],
     "harnessSchema": 1
   }
