From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bluemsx: 0-unstable-2026-08-23 -> 0-unstable-2026-11-25
Date: Wed, 02 Dec 2026 02:02:25 +0000
Message-ID: <596375.patch.00d84589231b@nixpkgs.nixlore.dev>
In-Reply-To: <596375@nixpkgs.nixlore.dev>
References: <596375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596375/commits/00d84589231b70700b4915255bb5924497a6b477
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bluemsx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix b/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix
index 5a33017f833e..0bcb1d1e399c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bluemsx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "bluemsx";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bluemsx-libretro";
-    rev = "e3086eb5d36d77fa11704cf53dc176686e70127d";
-    hash = "sha256-cwyXtawCUyM/ISswY+O3bzGFX0wNayb/VAIv99E9esI=";
+    rev = "75de53a3c851e1e951f09add6b59314cdf06b46b";
+    hash = "sha256-i2BMqa4jl4KZLBiaKJKVu1QAh9AgAWvp1t9h+k4+dmA=";
   };
 
   meta = {
