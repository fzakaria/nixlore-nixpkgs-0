From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.227 -> 2.1.228
Date: Wed, 12 Aug 2026 06:15:50 +0000
Message-ID: <551754.patch.7185ba3fe923@nixpkgs.nixlore.dev>
In-Reply-To: <551754@nixpkgs.nixlore.dev>
References: <551754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551754/commits/7185ba3fe92309ef498165075d24c6049d044f9c
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-code/manifest.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index da23ad20be4b..eac5dd7ab7c8 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,47 +1,47 @@
 {
-  "version": "2.1.227",
-  "commit": "5ecc7d5389d8b682652d0ea32eadd3e0eb537ee8",
-  "buildDate": "2026-08-10T19:04:57Z",
+  "version": "2.1.228",
+  "commit": "4a2077e9c39676b5c335919018dda18f476a7f70",
+  "buildDate": "2026-08-11T01:54:41Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "7432511ba3be818e01f23f6eef8630d214a8b618451e188c3c7d61a987eef6c7",
-      "size": 285046400
+      "checksum": "43484b1352cef03a08346f36ef0437755b1aad646ab9313ce187857b794b7247",
+      "size": 289298144
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "14484fb9a0480b6b638230685a7d9a248a5339b384a162e0df127e4a4a07249b",
-      "size": 294700704
+      "checksum": "7852f1ae0efb64d46d77a57d8852daddc4a6ffb58aeda6267bd3f3428adc09b3",
+      "size": 298977312
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "db47335532cbcab67a4b3ab16d8f3f77976bf85d53c7d79f8296538aa22bfce6",
-      "size": 300923832
+      "checksum": "2664006219497bf7021ac43156519cd42eda64ceb2a66f434ecab83e7831f942",
+      "size": 305118136
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "6832dc3f1797b890b71116e5f2dbbf9a83fd3d0498c235b4b0f9cd0e6e499ad6",
-      "size": 304282632
+      "checksum": "d535985e6941a3eb00179ccd7f52ceb0c6623a0305a518ebc4e6514f84a94c99",
+      "size": 308521992
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "8284d20a5d61e71502e69836b1598ba03f688f4d8de6c22105055fbf0af118f6",
-      "size": 294237544
+      "checksum": "1b8034fb30c90ea7471d6403bc610cb5173b7dedab3a92e89f6a91430c481876",
+      "size": 298431848
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "da7b62210da0000c09c7c29b217e166ccc66dad4c79c9e2bc8d52fc7b66f590d",
-      "size": 298885712
+      "checksum": "0285be21af52692e5d1ea2199171b45fc85d9ca62fb4a2d9f2c244c2bbca8de7",
+      "size": 303129168
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "a5d8bcc6549cf99a2ea35451f8034a12f0db919e63334477c72d42fc8e0d5c09",
-      "size": 292227232
+      "checksum": "841efce70b048ae03c752f79000cb6be5c2c2c4d0478f3eaaa762494ade9daf5",
+      "size": 296308896
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "68935d2c971ad417e90f1d5bb503c8773b218c7f7049fe35e502f0180232ff18",
-      "size": 286900384
+      "checksum": "e1d23400b3eef8f7b2ddde782ce4d3153aa88b5397d0f42813b8abbe0b47cbcd",
+      "size": 290981024
     }
   },
   "sdkCompat": {
