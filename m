From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vba-m: 0-unstable-2026-04-10 -> 0-unstable-2026-08-23
Date: Tue, 01 Sep 2026 11:40:28 +0000
Message-ID: <558767.patch.ebd7dd679342@nixpkgs.nixlore.dev>
In-Reply-To: <558767@nixpkgs.nixlore.dev>
References: <558767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558767/commits/ebd7dd679342acdb7f6200060b4f51eeb818cfc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vba-m.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vba-m.nix b/pkgs/by-name/li/libretroPackages/cores/vba-m.nix
index f5b26fe8b8e8..9c12225d1a7c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vba-m.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vba-m.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "vbam";
-  version = "0-unstable-2026-04-10";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vbam-libretro";
-    rev = "e8b2875d6cad10fc3c7c9f57bb5f1acc324d7c10";
-    hash = "sha256-tq2MxjPwVPkZotaZAKxmiz7Zjws22E8tK+FPcS+uujk=";
+    rev = "115defb3a318258ab84746d45258a1aec19d0b4b";
+    hash = "sha256-17Od/qXD3dy0JOi0FX46AvGGiJxN++qaXWzMfMX3q7M=";
   };
 
   makefile = "Makefile";
