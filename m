From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] electron-chromedriver_42: 42.9.3 -> 42.11.1
Date: Thu, 03 Sep 2026 16:15:46 +0000
Message-ID: <559572.patch.3877d1ffd9e8@nixpkgs.nixlore.dev>
In-Reply-To: <559572@nixpkgs.nixlore.dev>
References: <559572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559572/commits/3877d1ffd9e8c7d4cfac812884aa361b4ef01ec1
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
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index b546811c62b7..7ca9e125904a 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "68923728c4a777c64a7f4ea90f950c9859d981be341de75e8ee67265ebba28c9",
-            "aarch64-linux": "fdd4e11784b695bd0152b0aefb1262539ac763ec684cf8a3c50bb20ebcd2b084",
-            "armv7l-linux": "3cba937b4ccbe6d0409ed3064c1e126043e96160ac81183140eddfbb69366a07",
-            "headers": "1hjq26ssigp2dnfgg0wspsabvgpgm0cb63m5xkji9gsm2vf35rg1",
-            "x86_64-linux": "9abaadfe6c446613d3623ffb5de743aefba1afe4f8cb5928f293b330b0a7f2e6"
+            "aarch64-darwin": "61c9a592ac1245771981c04333e75ea53be72a94fc7685db9e1949dc0ccfa2dd",
+            "aarch64-linux": "e1acc5d4c8f906f325a6a83914a441bc96796c0d0513810566dc743d2bb5b448",
+            "armv7l-linux": "fd3f3d9e1602eaa2ff7573c6133af85719e984bd4e4c965d1b522c61a666333a",
+            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
+            "x86_64-linux": "59db172479dae441b643bbf5d4f52ff69e1b1d1c40c14075e8d01b10fc501e0c"
         },
-        "version": "42.9.3"
+        "version": "42.11.1"
     },
     "43": {
         "hashes": {
