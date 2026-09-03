From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] electron_42-bin: 42.9.3 -> 42.11.1
Date: Thu, 03 Sep 2026 16:15:45 +0000
Message-ID: <559572.patch.039875b6e040@nixpkgs.nixlore.dev>
In-Reply-To: <559572@nixpkgs.nixlore.dev>
References: <559572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559572/commits/039875b6e040c1d791b611baae3bfcd083f96852
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.9.3...v42.11.1
- Fixes CVE-2026-15764
- Fixes CVE-2026-15765
- Fixes CVE-2026-15766
- Fixes CVE-2026-15767
- Fixes CVE-2026-15768
- Fixes CVE-2026-15769
- Fixes CVE-2026-15770
- Fixes CVE-2026-15771
- Fixes CVE-2026-15772
- Fixes CVE-2026-15773
- Fixes CVE-2026-15774
- Fixes CVE-2026-15775
- Fixes CVE-2026-15776
- Fixes CVE-2026-15777
- Fixes CVE-2026-15778
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 788ab0cbded8..50e029abfca3 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "ea14213b15708bf571f4685772fb562a6469bcb9c49f4148077727d681e82e57",
-            "aarch64-linux": "1064e5cc5aa6490bb094b5e665cad4c8d520dcd4d52581ad68877793199fb903",
-            "armv7l-linux": "41439e99891463e9bca4799e13ad636d8ecc81afc05bb6ac616b12747ab01bb7",
-            "headers": "1hjq26ssigp2dnfgg0wspsabvgpgm0cb63m5xkji9gsm2vf35rg1",
-            "x86_64-linux": "46fc1cd5d70de57c372fbc0f36870c4c4d80b127a0d452d80bd577c5a7d39b7d"
+            "aarch64-darwin": "c9456e59279ffc891013dd3890214297f63b1b65ce6b3a748b8c9caf43853f56",
+            "aarch64-linux": "6d257ea7a680c7a206b05396843b4180a080294f3690fc7b02c605ad1704127a",
+            "armv7l-linux": "1e4c3af68002a764ce94fe1f5630716b79a39d61e8851f303907134b9719595f",
+            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
+            "x86_64-linux": "11551af0a5460ad6f6e1a606b3efdd6129747810f41f5e21253979dd84193db2"
         },
-        "version": "42.9.3"
+        "version": "42.11.1"
     },
     "43": {
         "hashes": {
