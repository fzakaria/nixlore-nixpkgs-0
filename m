From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mupen64plus: 0-unstable-2026-10-01 -> 0-unstable-2026-10-22
Date: Tue, 03 Nov 2026 21:05:38 +0000
Message-ID: <582827.patch.d2c845c68892@nixpkgs.nixlore.dev>
In-Reply-To: <582827@nixpkgs.nixlore.dev>
References: <582827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582827/commits/d2c845c68892bee5c186b23f1c555e977ea223d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
index fa63cb35f413..a83c0c1d8363 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
@@ -12,13 +12,13 @@
 }:
 mkLibretroCore {
   core = "mupen64plus-next";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-10-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mupen64plus-libretro-nx";
-    rev = "12edd2c74a517ff86dfa8cfc71ad75e4c10486d5";
-    hash = "sha256-QOFpfFmibuO+EvWA/CXar5aMKBZ0hACPVKLNiqElQ3o=";
+    rev = "15bada85906593376e8fd697f1b0b3af3a20f512";
+    hash = "sha256-mzEsTWERnOcrb60NHhPJVuHaf/TVWsNuMnhTv/KP4yE=";
   };
 
   # Fix for GCC 14
