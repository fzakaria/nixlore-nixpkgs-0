From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] electron-chromedriver_44: init at 44.0.0
Date: Wed, 26 Aug 2026 19:03:41 +0000
Message-ID: <556809.patch.685c6e5e5b36@nixpkgs.nixlore.dev>
In-Reply-To: <556809@nixpkgs.nixlore.dev>
References: <556809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556809/commits/685c6e5e5b36c2a6650bdeaa53b2c3119d390634
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.0.0

- Diff: https://github.com/electron/electron/compare/refs/tags/v44.0.0...v43.4.1
---
 pkgs/development/tools/electron/chromedriver/info.json | 9 +++++++++
 pkgs/top-level/all-packages.nix                        | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index c69cf956c4fa..ef1927603ca6 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -48,5 +48,14 @@
             "x86_64-linux": "662e9ecc009ea8143a944162e4ab06484aedf9e19cc1582743a3e70f9d5b65e6"
         },
         "version": "43.5.1"
+    },
+    "44": {
+        "hashes": {
+            "aarch64-darwin": "2ae9243bfc24fdb3827200b3f76951dac28bf1145e636ee203730ad6e96989c7",
+            "aarch64-linux": "589c9c395ea373602a48a1329ded0f23e5457d7d5c2d088fb05f89c603cb7d20",
+            "headers": "0jz1ybp3y9dmv1v39jixf8nnhypi18kjibr763wz44m1adx7q9x3",
+            "x86_64-linux": "d7d2c5e90b987d9c1eb917ad4438731d17f1e2f4414fbaa9ed0d3f48f0b3d105"
+        },
+        "version": "44.0.0"
     }
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d02038e2f2..8e50e5520cea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4758,6 +4758,7 @@ with pkgs;
     electron-chromedriver_41
     electron-chromedriver_42
     electron-chromedriver_43
+    electron-chromedriver_44
     ;
 
   inherit
