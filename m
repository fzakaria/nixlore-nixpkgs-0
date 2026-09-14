From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/43] electron-chromedriver_42: 42.11.5 -> 42.11.8
Date: Mon, 14 Sep 2026 14:35:35 +0000
Message-ID: <563238.patch.d2251b7daf24@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/d2251b7daf246ff244b0b0c3c1577de01d929269
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.8
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.5...v42.11.8
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 5acfb61af59f..c0d07318f619 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "b0d947f4ba604ea800ec241ed087d1b3dcf1d5937c0877db00ed5ad972c15170",
-            "aarch64-linux": "f72816714fadd5b4d6b357ee009ffdd1d3a1d9378d55d02dcfa315a4f633114f",
-            "armv7l-linux": "ab5209d3f967e2c4d8ea12c413d7c31c9ca53ad5b53a06d4007b9fdfb4b09905",
+            "aarch64-darwin": "f937420d0e823498b8ea49dda34ba8dbc4f137426f869f92721f357ae84e6693",
+            "aarch64-linux": "3d40ddfc99ccbdf78c231ce878d0cf51abbe1c96e254a6546bb4b11fe908500a",
+            "armv7l-linux": "08a106ca5ec9d25fe6b5d6a6221a212457992305a46953d40de733bba412409f",
             "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "fcd68e54dcc627117342d3125c2aaa37a37b719a5e8a06bfa9cd4fe4a6b6f87f"
+            "x86_64-linux": "e06da2565895c5ea7a385b207c05a52bf22262191bbdad9cef44d9e304dd838b"
         },
-        "version": "42.11.5"
+        "version": "42.11.8"
     },
     "43": {
         "hashes": {
