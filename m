From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/53] claude-code: 2.1.195 -> 2.1.196
Date: Thu, 06 Aug 2026 15:48:15 +0000
Message-ID: <549917.patch.f00a93b44b23@nixpkgs.nixlore.dev>
In-Reply-To: <549917@nixpkgs.nixlore.dev>
References: <549917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549917/commits/f00a93b44b23f194ca56e8864ccf3d03bbf1fac9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 4.8)

(cherry picked from commit dae9d56d099bef6cc3b31a75fd23d724d3cc9d23)
---
 pkgs/by-name/cl/claude-code/manifest.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index 5686ba02f5b0..b9a90d778bd2 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,47 +1,47 @@
 {
-  "version": "2.1.195",
-  "commit": "4603aa3f2ea164bd0974f82eb413ae7acc99a7ee",
-  "buildDate": "2026-06-26T01:56:37Z",
+  "version": "2.1.196",
+  "commit": "a4ca500badcac68511fb5f04303e32e4360f3dfb",
+  "buildDate": "2026-06-29T01:55:28Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "8b45adad93f336ab95f33e714494b19fd3377a494eb05c122c8677bc895876ad",
-      "size": 224682640
+      "checksum": "6fc6e61ab7582c2bf241225ff90d9f79e91d69380cb9589fc9dedd3a30070f5a",
+      "size": 225782608
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "7eb8716e6d6e6a278d13158793529336290837fca457facfec656f1b1a287c60",
-      "size": 234066032
+      "checksum": "32c74d66e27b9ca77aea638fc46cb11c90470bd0d294b2a981065da8896d1ee0",
+      "size": 235139408
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "b02279999058dc80a0e1c5d39463d1545a178615492f84139aac8d61214a7e9a",
-      "size": 241154800
+      "checksum": "05aa9189d335d1e921ca9608acd699193e661559aff56704456ce5bda6fd4dd8",
+      "size": 242203376
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "8323e70125063147a4478b957745d835a87e5e72ffd25b838ea9a841c03e6a37",
-      "size": 244276024
+      "checksum": "eb933c6dd5534db89b83ba09009d5c0932bd1395f7e3bb0f34ba37eec37bbade",
+      "size": 245373752
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "52713b5f7690764b3b4742807b1a6fab24ce5e01dabf82964b97f519e8f9e7fe",
-      "size": 234403000
+      "checksum": "0591ff8e1378d3773c85456d0c812bf79b333cac2d06396cd076ecfc75022ba4",
+      "size": 235451576
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "63a2b3291369ff85e970c0cfd3767bb48065071ec12fb2d0055387ccde511541",
-      "size": 238977408
+      "checksum": "fa7e93303ea5eda7defce9f70f360c1f951b06f9f36b03296baffbade512049f",
+      "size": 240058752
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "3ef7fb7b16e169739640fe2903ee7011cff8b43d2dbb15f9badc9b11cfad18a3",
-      "size": 234930336
+      "checksum": "180d7b279455e8b89d4353a5146447be2f80b80fb0db14bdc6dd9cb98c0aef09",
+      "size": 235977376
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "038fb49213c0ac828b5a8a1f31cf510753d7e7891e9ae4596673a602cff251f5",
-      "size": 229410464
+      "checksum": "882ed64ae93385067bff7b1e1d1975898f1cbca739dff322e0e370cd2db3e6ed",
+      "size": 230444704
     }
   }
 }
