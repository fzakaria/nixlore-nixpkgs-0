From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-code: 2.1.293 -> 2.1.295
Date: Fri, 09 Oct 2026 04:51:29 +0000
Message-ID: <571990.patch.b2eef5e53c9b@nixpkgs.nixlore.dev>
In-Reply-To: <571990@nixpkgs.nixlore.dev>
References: <571990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571990/commits/b2eef5e53c9b88ab6cea660c7fcae1955bbba48b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/manifest.zst.json | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
index 4936e444f544..d898ad72c05e 100644
--- a/pkgs/by-name/cl/claude-code/manifest.zst.json
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -1,57 +1,57 @@
 {
-  "version": "2.1.293",
+  "version": "2.1.295",
   "manifestSignatureEnforcement": "flag",
-  "commit": "3abc54a9d60b4d12c627afad22d6e5f58a6199d2",
-  "modsCommit": "765f236fe1bfcc678e0ec59af9170fb7d6771a3a",
-  "buildDate": "2026-10-07T06:57:50Z",
+  "commit": "07e8f67ea3282bf154a9e05673a0942b1b173cef",
+  "modsCommit": "71cdddec623889d38af14b7a489670a03186f659",
+  "buildDate": "2026-10-08T17:10:20Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude.zst",
-      "checksum": "28388647d76919972795439c4ac43654985a36b9bd18a8a541a9e7c78286ffec",
-      "size": 78779601,
+      "checksum": "37934434b3ccd48c4fcccfb6a30a0145fffccaba8c8e935e8e3bdff0a35024a9",
+      "size": 79774246,
       "bundle": {
-        "checksum": "8433d0d9cd0dc718601daba8da8c58f3eb08976d865458c47746dadffc4bfbc3",
-        "size": 78796164
+        "checksum": "9d6405864fdc2c957d81adb0fcd0b42f568b4ccc1ab741ba9e5bed581a4f75eb",
+        "size": 79800612
       }
     },
     "darwin-x64": {
       "binary": "claude.zst",
-      "checksum": "969a39b6b64c8e2d91ca4751e5f96439c3960e6029c5af4c0bac5e546b0a180d",
-      "size": 82996143,
+      "checksum": "2568ab3f0572d1753f521d65412501ac71dcba253b2171da4b75ecf5df4cfcf8",
+      "size": 84026128,
       "bundle": {
-        "checksum": "d96fccce310b4c47363a4305afa7944bd942c9d09d94933fcd1f692140c5e614",
-        "size": 83003941
+        "checksum": "476dfdd1664443c67156f200faea54be81ef4a6204de6362e28c81699e71b38f",
+        "size": 84029255
       }
     },
     "linux-arm64": {
       "binary": "claude.zst",
-      "checksum": "031f4c6c3489065ffc4942e06b920b6fa52fb03830bb375fae6919c11537d725",
-      "size": 87847361
+      "checksum": "9b32b47ec4b3fa5b884e12b7e130e94338e7787d5db031adf48e1b20e3a893ee",
+      "size": 88860590
     },
     "linux-x64": {
       "binary": "claude.zst",
-      "checksum": "25786da347c30641dc6c50733d090d77cb540f105a61af7e9895b56e39fe16a5",
-      "size": 88583323
+      "checksum": "71164c85f9d226928dec7acda1baf000f1991eb14fcec106536d84bd914032f8",
+      "size": 89586953
     },
     "linux-arm64-musl": {
       "binary": "claude.zst",
-      "checksum": "befc1849bdc2b0516646c3761340bcbe24fb2f06675c0a2e7dc8e84bef6fb823",
-      "size": 86247982
+      "checksum": "727051b35aa357b80e61044044a40e0c5e1c01060eac22902cb249030ae366b7",
+      "size": 87276174
     },
     "linux-x64-musl": {
       "binary": "claude.zst",
-      "checksum": "3ebe36274ca5b43dcf55102774998ebad2f4f36e976a0e18639d995d77964796",
-      "size": 87007611
+      "checksum": "e6957660c0b386d31d7fe0c713f879d702558763ea2d76a8194f8206d9c8f436",
+      "size": 88025322
     },
     "win32-x64": {
       "binary": "claude.exe.zst",
-      "checksum": "83cb0bd7fed48fa6c672a3e6e8a0a752e64bd93cf8d3076fee81bab4f89fb7c8",
-      "size": 90886108
+      "checksum": "d2e29494ec8335758ec41323495a2c79769a5b4e353cf8465422f63c05235b84",
+      "size": 91878666
     },
     "win32-arm64": {
       "binary": "claude.exe.zst",
-      "checksum": "d4dd9a840bc8a839a57674fac621969a8a91ba05814070d119e114cd1a00b092",
-      "size": 87214350
+      "checksum": "702b01e74299c9fc076f60c6b9df0a4552dcca5fb53cad6a19840ac9520b427c",
+      "size": 88231000
     }
   },
   "sdkCompat": {
