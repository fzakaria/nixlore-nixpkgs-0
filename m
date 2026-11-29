From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce: 0-unstable-2026-11-17 -> 0-unstable-2026-11-22
Date: Sun, 29 Nov 2026 15:55:39 +0000
Message-ID: <595095.patch.e56eedd945df@nixpkgs.nixlore.dev>
In-Reply-To: <595095@nixpkgs.nixlore.dev>
References: <595095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595095/commits/e56eedd945df0e7fb5d98876258458b2647116ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
index 2dd3d5a5bee0..aace7a61fb9a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-libretro";
-    rev = "0c9db4d5d65d661100354442ff426585eaff4987";
-    hash = "sha256-VL+5+TSz5SsqqN7ZLKi7m+KZ6k4kFNidgi1d/yONnfQ=";
+    rev = "974fe085a9842be2069afc95beaf469a90e9ae44";
+    hash = "sha256-rlfs4xbIAnq0aXLaBAE4x1M2OUVv19Y4jF4JZOjvqv4=";
   };
 
   makefile = "Makefile";
