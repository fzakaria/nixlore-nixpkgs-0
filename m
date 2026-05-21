From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.145 -> 2.1.146
Date: Thu, 21 May 2026 07:44:27 +0000
Message-ID: <522527.patch.bbca971db9be@nixpkgs.nixlore.dev>
In-Reply-To: <522527@nixpkgs.nixlore.dev>
References: <522527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522527/commits/bbca971db9be0fb2429fafd0b193f1f9c3ef04e2
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
---
 pkgs/by-name/cl/claude-code/manifest.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index 992b4967d5ae..69a960e98670 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,47 +1,47 @@
 {
-  "version": "2.1.145",
-  "commit": "daa4c3755d45ab0cf97bb41db8c03bd2dfd2ff5f",
-  "buildDate": "2026-05-19T01:56:17Z",
+  "version": "2.1.146",
+  "commit": "c900a8c71aa966a1a8bf14c49139d87fac9ae881",
+  "buildDate": "2026-05-20T01:57:57Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "368dcd9709c85534f673071e7cc8eb5422bcff367fb9bdf5ce25d9619aab7ef5",
-      "size": 208546464
+      "checksum": "b16f466a2213a04cecf1ad958201655148a49f42952134e6ae182257ccfc08f3",
+      "size": 211056288
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "c23dc566214279d0708f4212261f023d8e63d5af5aef91638ebfdc090b3e33de",
-      "size": 211044112
+      "checksum": "6bc14f45e28ea6c8c34220c88327bb72a38c5f978b9aa44d0cb34375cbf78837",
+      "size": 213570448
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "75ad61d690d79440c82b5841444e1b42caae55736af37c97dd0e068ef20ce390",
-      "size": 233944712
+      "checksum": "af25334c7a2632a531b34e3f4c0d69763b997149d31d5f0d748e44813758806f",
+      "size": 236435080
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "b3ffbc12689bfe81389d6577787fcea4cab81bd3b6bba9b719e73770b62d720e",
-      "size": 234022608
+      "checksum": "825d5301380f1f5f466c5268de25a062927be658938fc1d630cfa02c521b8185",
+      "size": 236512976
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "3a73f058b2225a4210931362bc9c98e486e3362ca28b339281755737fb375c7c",
-      "size": 226799448
+      "checksum": "256703637576ef323b8f87695b81e65a7bdc66327f1512dacc9257b7896e7a0f",
+      "size": 229289816
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "cfc95961a41329204405c4b0e257cb467821133eb7bdb1ca0866dfe789d5d442",
-      "size": 228416560
+      "checksum": "e8ab94b1ffb9d9213134d4addfe5d3fe6fd10c524aa2927667e543ac165a7242",
+      "size": 230906928
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "1da511cee5d3a4968634174498e9148635a5908d7f6ea5ec91b04d531c20c3bc",
-      "size": 229910176
+      "checksum": "b585bbaf085554757b627e5ed87aa5c153abb90ef408fb43b0311453b72e8bc2",
+      "size": 232326816
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "b6b920c757e08ff3e4f0dc211360ad7815db539d4915bb691e57ee4d34db31e5",
-      "size": 225875616
+      "checksum": "159488363d937bbac11c55364246513f677e94e681d7431e1622336250091c00",
+      "size": 228292256
     }
   }
 }
