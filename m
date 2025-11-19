From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron_39-bin: 39.2.0 -> 39.2.2
Date: Wed, 19 Nov 2025 05:10:09 +0000
Message-ID: <463086.patch.1d61120515a7@nixpkgs.nixlore.dev>
In-Reply-To: <463086@nixpkgs.nixlore.dev>
References: <463086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463086/commits/1d61120515a77d8659363a897319b5e2d8f5142f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Produced with: `./update.py update --version 39`

This update fixes startup crashes in some apps, among other things.
---
 pkgs/development/tools/electron/binary/info.json     | 12 ++++++------
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index f4283a21e2f3..3a10de44ec1a 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -34,13 +34,13 @@
     },
     "39": {
         "hashes": {
-            "aarch64-darwin": "3ecbe543ebc728d813ea21f16cedebd6b7af812d716b0ede37f1227179a66c3e",
-            "aarch64-linux": "da7db0ead43e1f560fc1ade4aa50d773d75a5c5339d995f08db49b6fb7267c23",
-            "armv7l-linux": "87fc8b6903559deab6c2aada4e03dddba06a0071b10ecdc6a116da0baaeb639d",
+            "aarch64-darwin": "9d5c079e5b5a268550a9dbca46c970584007b0fa1f3230d04046b201d3d56b26",
+            "aarch64-linux": "359248b7a62bcb6e537433b43efaecea490831d8e119cf819a0018d8570a118f",
+            "armv7l-linux": "4387afeea2bc2f9adc32c70ab26c3b805f34434e5861440bf5a148ae1dd685d9",
             "headers": "0pnmlknafq1d4hmfhpqpxv87sqrr9rkv3kz0r5y016j7yldjibh0",
-            "x86_64-darwin": "721ec50aac1c2c4ce0930b4f14eb4e5b92ce58ac41f965825dc986eb5f511fee",
-            "x86_64-linux": "c1f2f123dee6896ff09e4b3e504dfbfe42356c0e6b41b33fd849aa19fd50253d"
+            "x86_64-darwin": "1fff00917e10907616728d3041e047985d0fa35322461f04c3082ac439f10662",
+            "x86_64-linux": "bb75adca8ed22a3400c7fe546af1386d44ea141ecbee4423dab491368184f899"
         },
-        "version": "39.2.0"
+        "version": "39.2.2"
     }
 }
diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index cc8df047a162..85cb1266d0cd 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -34,13 +34,13 @@
     },
     "39": {
         "hashes": {
-            "aarch64-darwin": "98c036b4be864a3b6518142bb82ec329651d74bb3d38c6e8693058e8cb0a22f3",
-            "aarch64-linux": "ee24ebef991438cb8d3be0ec97c06cd63201e7fdbeb85b57b133a0a0fe32519d",
-            "armv7l-linux": "82b4855a5dcc17548da7826fbb6cc2f98cef515ad09aa5c24fad52bb076161cc",
+            "aarch64-darwin": "00a167d6d9f706e3cf2aa6f487d029a92e957acfed5cee43e54dad968b6c0f3b",
+            "aarch64-linux": "6812975dfc49e9646e724eea749a0488169d0e409b8c8d70115f0bb4376a091b",
+            "armv7l-linux": "295d67157ac5d9cfff4be19c2d039e42185007c5ac89a5a5d2339c833caba7a5",
             "headers": "0pnmlknafq1d4hmfhpqpxv87sqrr9rkv3kz0r5y016j7yldjibh0",
-            "x86_64-darwin": "daae3a502e68195a30700040d428a4edb9e243d9673dcd10c3f01a5cae0474d5",
-            "x86_64-linux": "d11ae58e17f8f3759d67dc03096e979743825a5a4ea793357b550c50c1881b35"
+            "x86_64-darwin": "10146a0d7f715a4cba5ee5f48608c1dc40f84f899bcbc85e8d42f2db846bf621",
+            "x86_64-linux": "0a0aaf15bcdfd053340d912c8116501292e80bd7b36f04fe6d8ba0e3f15869f1"
         },
-        "version": "39.2.0"
+        "version": "39.2.2"
     }
 }
