From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/43] electron_42-bin: 42.11.5 -> 42.11.8
Date: Mon, 14 Sep 2026 14:35:34 +0000
Message-ID: <563238.patch.b2db4b3c6b1f@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/b2db4b3c6b1f7225ad686110b3ca39b9e402ce47
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.8
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.5...v42.11.8
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 102da0764eba..daf735604471 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "34b8f9a788d6254528f9a2082e436f1fa8d4ea78934c716ad0b5bccfa38c917e",
-            "aarch64-linux": "7cf3111c13111e6fdd50c55d80951c843a056abfdd99f78249af4f8aa984add6",
-            "armv7l-linux": "5b33509df11dc744767d260555e3c0576ab2b051b327939aebcb7b3595ede667",
+            "aarch64-darwin": "9e2d2d2c3706e522ba2b32556b7c9dd06a1c7b9925fc1c282f6f8563ac9b0f2f",
+            "aarch64-linux": "5bd33d00b85a6b88addab325f89cf0072d0be3986d803ec774a16c7b0b8662df",
+            "armv7l-linux": "73d6d5ca0f5914d3e2eec77a4ff2ee29dfc825f4b84c513ab395fe7b6d907b7e",
             "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "a97961deaa460384622156e9d8b02b9a9d7fe90942ece38c397a3f7b53cb6d04"
+            "x86_64-linux": "2bb665f0884f4ce6b7eb4fa7e23435616458e61c6548c9bfcc69816126684e83"
         },
-        "version": "42.11.5"
+        "version": "42.11.8"
     },
     "43": {
         "hashes": {
