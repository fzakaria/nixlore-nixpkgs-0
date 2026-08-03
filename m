From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.neocd: 0-unstable-2026-04-20 -> 0-unstable-2026-08-30
Date: Mon, 03 Aug 2026 06:26:04 +0000
Message-ID: <548695.patch.cb3ec1a7e254@nixpkgs.nixlore.dev>
In-Reply-To: <548695@nixpkgs.nixlore.dev>
References: <548695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548695/commits/cb3ec1a7e2548ca1869f47feb13eaaa170c91837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/neocd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/neocd.nix b/pkgs/applications/emulators/libretro/cores/neocd.nix
index 9a5bb699732d..cdaa4e2802a6 100644
--- a/pkgs/applications/emulators/libretro/cores/neocd.nix
+++ b/pkgs/applications/emulators/libretro/cores/neocd.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "neocd";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-08-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "neocd_libretro";
-    rev = "9e9ad181bed60f84f9cff02c03617b41e8a31cfe";
-    hash = "sha256-1rmoV6jxClTSRWNzsYepP8VSHKbSB+HUOLkvRrvYz/c=";
+    rev = "3118c6901787e863e80e79170d02d47657b3b0ab";
+    hash = "sha256-PGGQexuQDNYgfVghNxR9pd8FEauimm6rxCSn2ylvY18=";
   };
 
   makefile = "Makefile";
