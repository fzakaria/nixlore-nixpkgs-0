From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.296 -> 2.1.299
Date: Wed, 14 Oct 2026 04:45:11 +0000
Message-ID: <573886.patch.39524813ed97@nixpkgs.nixlore.dev>
In-Reply-To: <573886@nixpkgs.nixlore.dev>
References: <573886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573886/commits/39524813ed9799f65bf576d68ddf6aa4d63b0d95
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 51 +++++++++----------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index c602f487ef1e..f8907a59afa5 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,63 +1,60 @@
 {
-  "version": "2.1.296",
+  "version": "2.1.299",
   "manifestSignatureEnforcement": "flag",
-  "commit": "fdb6c17a97b6e0e3cf15e3566663fca58e7c43a9",
-  "buildDate": "2026-10-09T14:48:00Z",
+  "commit": "c416f56ec7eca27e49747c35af51d5c92c856ba1",
+  "buildDate": "2026-10-13T22:06:14Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "26426aa3dcf41b0f554951766c3c583cf243345ca3d32fa590caf84685be5f97",
-      "size": 80134216,
+      "checksum": "b510036268e62391c50f72c846319325958289283ee2dcc2b93c48f6f3c1d0ab",
+      "size": 83064935,
       "bundle": {
-        "checksum": "0e4b5ce62190b45b9aa2ff5311404b227c47232f5ff09c6e1ec285d17e644402",
-        "size": 80149558
+        "checksum": "4fa9694b79752a9a7e755eefa26978f0645aacfc39556267795fe45b6aa9f8fc",
+        "size": 83068622
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "6f1d6f926a303c423eb4815a01764165ed4375054bfa8ef6203e55fc806f50ac",
-      "size": 84394829,
+      "checksum": "47d60e863db060992020f1b6add9b1342cf1808248239e920fb29a7a136cd1f6",
+      "size": 87828689,
       "bundle": {
-        "checksum": "31a721b22f5e6039baf241a151d2f778c4b8d864539335385f35ec241cc3df50",
-        "size": 84390337
+        "checksum": "d55abe38f7972556711bb138728a10cd4e9544cbacf0ec95f13de063debdf17b",
+        "size": 87803040
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "23aa91437a06eff80a65bfc32b0e4b5a6dda3e821019c543696c154274e56913",
-      "size": 89208531
+      "checksum": "c9c8b11eb1d5bfad71820e6bf39254b75bd75c95f9e2921332526c60fcb32587",
+      "size": 92333403
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "fac1d78be9446052ac084878c04c2648abb6b22d53279a685fa19ee517d74410",
-      "size": 89939877
+      "checksum": "20ca25213130255bacdcae3ed5df3fc99e1d8e86cdf46e9188b7ff9c1b478fa4",
+      "size": 93164406
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "a6f1ae5219e4ad60ebec2136c2ec27bb12cc674c2db66768ea46566ae28e52c8",
-      "size": 87620237
+      "checksum": "8aedb90a7351fba268cc3c4aaaa585d43def1a6076fcca37a37859fabc48a8ee",
+      "size": 90689368
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "ca4feec52ea8d8c1aae0959bbb25d656aa2c9f9781d9225fd19e824a15479a46",
-      "size": 88372013
+      "checksum": "61255662f269895254de0b696558d0132e992ab868d1ea185fe07217bfd6d985",
+      "size": 91585340
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "3c03de917c2ac45f9e4bf8d6670f843d2eaa9bbd57170c0ede5b2a3585ec4297",
-      "size": 92248996
+      "checksum": "f0584be0fbaf0853072de7b532e6c4078f5d2c38ea70a4c711032408a78edd8a",
+      "size": 95700039
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "e638b6c6f831f5d51839caef7a7e8ccb68fc4b0c0ee51339a7fe2aadf5ca7528",
-      "size": 88583594
+      "checksum": "e40a912906de9dff61624b5d36a66c65e32a67d1603cc8a0174d887721bf1fed",
+      "size": 91644699
     }
   },
   "sdkCompat": {
     "testedWrapperVersions": [
-      "0.3.261",
-      "0.3.263",
-      "0.3.265",
       "0.3.266",
       "0.3.267",
       "0.3.268",
@@ -74,6 +71,8 @@
       "0.3.280",
       "0.3.281",
       "0.3.282",
+      "0.3.283",
+      "0.3.284",
       "0.3.285"
     ],
     "harnessSchema": 1
