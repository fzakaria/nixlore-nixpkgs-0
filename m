From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] claude-code: 2.1.152 -> 2.1.153
Date: Thu, 25 Jun 2026 06:42:23 +0000
Message-ID: <535156.patch.9fb22582c2ba@nixpkgs.nixlore.dev>
In-Reply-To: <535156@nixpkgs.nixlore.dev>
References: <535156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535156/commits/9fb22582c2babda0ea93836fa7da67e38aaecf7c
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
(cherry picked from commit 044d26494a2ab6efa5e4d0d32a6515e3b3ebd63c)
---
 pkgs/by-name/cl/claude-code/manifest.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
index 235daf2e9dd2..7ce1171e504d 100644
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ b/pkgs/by-name/cl/claude-code/manifest.json
@@ -1,47 +1,47 @@
 {
-  "version": "2.1.152",
-  "commit": "228d8c605defcb10a183db2dbf364a2d6c490c8b",
-  "buildDate": "2026-05-26T19:31:46Z",
+  "version": "2.1.153",
+  "commit": "6cfd211761f355dcebba152b66399d0416e445d2",
+  "buildDate": "2026-05-27T20:11:39Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "43cb9361f7bc48c39214d5f125003b8de0ebde5cd6a1173e6b74fcdd10966d46",
-      "size": 214210080
+      "checksum": "449d9c89d7a63b1d427d912a7bd6e6f23f9a7b363866697c9fa9a0012546b254",
+      "size": 214457760
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "e9ecf8da70518a4ff852baf36c9eac369762a4568ba3cd5078fa894303e39735",
-      "size": 216724240
+      "checksum": "4b90521c64b728caabe221737ce8a83d362ef0852eee7d789f014f7ff73ce97b",
+      "size": 216971920
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "35ef2685c4f679b5c4610ef56b30a680b6d595b958b4fa5ec0bfa2852195f345",
-      "size": 239515272
+      "checksum": "6277fbbea72228a069e4719fc3e5fa36f16749247a2321c520dae93e83e92d9c",
+      "size": 239777416
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "5155bdca27f754aba0d2fe2f80336f5fd4793224561c234a723f0ccef654a8e8",
-      "size": 239650512
+      "checksum": "214f603f31942162dac9a65f18d43b3ac646ae215240fad481c4aad6c60f2e38",
+      "size": 239896272
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "b374ef7f8c59d10a04071f6c50ccd83008188b7db26589f4fb359ee435d49929",
-      "size": 232370008
+      "checksum": "5071eceaedd2d4d6b085faa46e1a60befad432176a9ec39fd10c004564381308",
+      "size": 232632152
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "d4cd1951ceb25ef2bed74cd9e0dc6dec4f1219f086a35a1433eb988443096e48",
-      "size": 234044464
+      "checksum": "fb2b406b244466db17b48e2864ec7c90b852ef3f404bbb1d9c9bf914efee39d1",
+      "size": 234290224
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "bbea6d550bdd765c3b9e3b1fa19a49d04dd16c1687e5b21f9e0974a18b867a73",
-      "size": 235329184
+      "checksum": "8bda00dba0e8b44e67966a07ee32cf23032f7ebb90e77d4f82ab2e39b1118623",
+      "size": 235564192
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "fd4711d17e9576fec0998c85a3726e43c26e7735e1f4552064310897acf1781b",
-      "size": 231294112
+      "checksum": "240240e32f10bc7d4124c1c5603313e243cabaae80e174e2c6eb27f5b1e1ebe9",
+      "size": 231529120
     }
   }
 }
