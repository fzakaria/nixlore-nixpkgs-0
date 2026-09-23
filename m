From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-08-01 -> 0-unstable-2026-09-22
Date: Wed, 23 Sep 2026 02:30:26 +0000
Message-ID: <566070.patch.ee1f2713a6b6@nixpkgs.nixlore.dev>
In-Reply-To: <566070@nixpkgs.nixlore.dev>
References: <566070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566070/commits/ee1f2713a6b6ab87b9329b6c834ec83707f58907
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index 6e5c1fe2c52c..9ed19fedc926 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-08-01";
+  version = "0-unstable-2026-09-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "c8c242db75a559246d6d51017e6dd4ecd75d6a9f";
-    hash = "sha256-InKQfyd2iBHUAmyb1GVi+g6nqsKstElvUadWt4eBrcI=";
+    rev = "9d7983826ea792f6cce7fdfe6c09488129c6f886";
+    hash = "sha256-+052OnC/iPMI09vcP5XTTxnQuwBgDmZ6Ua/d9AEQjUY=";
   };
 
   makefile = "Makefile";
