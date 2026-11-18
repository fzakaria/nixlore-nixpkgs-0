From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce: 0-unstable-2026-09-26 -> 0-unstable-2026-11-17
Date: Wed, 18 Nov 2026 06:12:27 +0000
Message-ID: <589767.patch.785be2119365@nixpkgs.nixlore.dev>
In-Reply-To: <589767@nixpkgs.nixlore.dev>
References: <589767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589767/commits/785be2119365f5206731419df8ff2d1688b9f0fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
index b1d3d7392535..2dd3d5a5bee0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-libretro";
-    rev = "b96c11e095b6a40a412d2da02766ae1c3f4fd539";
-    hash = "sha256-yT1hWeqOcV1O20sn5r9bV6XL9TDePyokt23jymsQ6T0=";
+    rev = "0c9db4d5d65d661100354442ff426585eaff4987";
+    hash = "sha256-VL+5+TSz5SsqqN7ZLKi7m+KZ6k4kFNidgi1d/yONnfQ=";
   };
 
   makefile = "Makefile";
