From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-gba: 0-unstable-2026-08-23 -> 0-unstable-2026-09-03
Date: Wed, 09 Sep 2026 21:33:45 +0000
Message-ID: <561737.patch.7ed4d47e351b@nixpkgs.nixlore.dev>
In-Reply-To: <561737@nixpkgs.nixlore.dev>
References: <561737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561737/commits/7ed4d47e351b06989185e99c65a2a68912f525e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-gba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-gba.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-gba.nix
index ce84a45b74d4..a006edfd128e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-gba.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-gba.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-gba";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-gba-libretro";
-    rev = "bb9edd1d611f245cd5aeb0b39986f2ecf6ec843f";
-    hash = "sha256-E8DTXn+1ar7LwLwLUZqonmaYieX3BGfhjgxGFOz8F44=";
+    rev = "b158166237b17253188cfdbe73a8a0b9fe4b3a8c";
+    hash = "sha256-0G1H3VdXtgj+cU2gT9F7135NFu+vyk3hthIjKBweDyQ=";
   };
 
   makefile = "Makefile";
