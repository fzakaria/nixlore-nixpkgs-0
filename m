From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tbs: 20250510 -> 20260724
Date: Sun, 08 Nov 2026 21:21:37 +0000
Message-ID: <585121.patch.fa2496424714@nixpkgs.nixlore.dev>
In-Reply-To: <585121@nixpkgs.nixlore.dev>
References: <585121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585121/commits/fa2496424714e2642a98c60c5c5de25b77450f56
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tbs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
index 2fe60b5b76e3..050f0a8c0d8d 100644
--- a/pkgs/os-specific/linux/tbs/default.nix
+++ b/pkgs/os-specific/linux/tbs/default.nix
@@ -13,22 +13,22 @@ let
     name = repo;
     owner = "tbsdtv";
     repo = "linux_media";
-    rev = "3f1faba3930568fd2d472a2fe8c57af8d7084672";
-    hash = "sha256-tq92yqJVJgAYy7PTY/nk0Q6sWJ0kdSrw38JEOOhfwGQ=";
+    rev = "2ce787de9f6e81b4294692a45de15596ae2e1322";
+    hash = "sha256-mY+InJqBIdZYkPnHPiNQiGkpmxvfdJITsUpRe3+jfUQ=";
   };
 
   build = fetchFromGitHub rec {
     name = repo;
     owner = "tbsdtv";
     repo = "media_build";
-    rev = "bc02baf59046b02e3eb71653d8aa8d98e79dc4e1";
-    hash = "sha256-P0ASmWro3j3dk7LZQbUKXcGL+2c9fdjM7RgEfk0iDMs=";
+    rev = "ff326ab69e786d447a0e0e967cb45acb5d5ca9ff";
+    hash = "sha256-wRmTVyBSHzVGUWYB//B7Q/ewtZJvP7+GlA6tPcACYjw=";
   };
 
 in
 stdenv.mkDerivation {
   pname = "tbs";
-  version = "20250510-${kernel.version}";
+  version = "20260724-${kernel.version}";
 
   srcs = [
     media
