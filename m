From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/67] claude-code: 2.1.137 -> 2.1.138
Date: Wed, 06 May 2026 07:42:02 +0000
Message-ID: <517170.patch.9f10359d0fca@nixpkgs.nixlore.dev>
In-Reply-To: <517170@nixpkgs.nixlore.dev>
References: <517170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517170/commits/9f10359d0fcaa4d67b2a5e59c3de0933cb7d899b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
(cherry picked from commit 4faefc9c75603a115e37025aecc5d1f01b40a9ca)
---
 pkgs/by-name/cl/claude-code/manifest.json | 24 +++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index 5502e19ec7b6..d094ae0572dd 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,46 +1,46 @@
 {
-  "version": "2.1.137",
-  "commit": "88a017e5d1d4c7de4e6de6a496ac08c9c1b77d79",
-  "buildDate": "2026-05-08T23:09:27Z",
+  "version": "2.1.138",
+  "commit": "d6d494651eb469be2ff763ef8d1b882aba8ca635",
+  "buildDate": "2026-05-09T04:12:33Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "6d91ce741b8aa129fd43c2f844b39dcc1fec8cfd77e8e5a1ed0f0e7ba54cfea9",
+      "checksum": "759d23ce626193c89bc8b35c5c6ca8a9e33b9c2e504ee143e4cd119988774097",
       "size": 205062416
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "bc71e2701a196c1eee65d0cda675f40118aaf11ce469831bb45092fc342527ff",
+      "checksum": "d99d3a7afd63841943906b11ed8791b0ee47fe5cf95601a8b805c20900014f54",
       "size": 207568336
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "8198e7c845a4f3806504b7350424158970c24c56724de400675d6597507d6183",
+      "checksum": "693ecca41a62d58fee660884bd982ca5cdeab5b277925fcdfe880cdf02f98671",
       "size": 230471304
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "ae29f87fdee2d42b5e9ff05c84256bf50a0e7edaa2d58975f9b4b2bd2c29897c",
+      "checksum": "c3c56ffbc12cf16e40c33687c9fe6361ed250c35a9e1718d0c38d49049f5f8c3",
       "size": 230577872
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "a0fc2fc56e36e281bf2849c6edb7403fa2d97a4ca68d555cfa18c9232fdd7d8d",
+      "checksum": "55652a05de92d2e374b5252834f013263df92450f0d9d43dbb7594fc33f448d4",
       "size": 223326040
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "35e6c7fd0e03717a74e3fe8b016ca7ee448131d3edf060f82164a573cb818449",
+      "checksum": "98c58173ea8237177ba82655c179b5ca9d2b011ecfb42e8fd5f7e1f227dac81b",
       "size": 224971824
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "4bb6443d136278fbb8acf637cdf3481e5db5c547a7f9bc4658dcd8630279dfe4",
-      "size": 226494112
+      "checksum": "dc693422b5323196042459ce3eeb6d4b8dcded302ec30f4fad4c10340231f708",
+      "size": 226494624
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "83db287224382522157ecbb733f63f51cbc1fb5d048a3950ee2a05c779edbfb5",
+      "checksum": "ebf483b9cee98d13f65f9ea16ac5bdeaef3a6dae8f203242cc84379cda3308f0",
       "size": 222451872
     }
   }
