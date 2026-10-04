From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-09-19 -> 0-unstable-2026-10-01
Date: Sun, 04 Oct 2026 00:08:20 +0000
Message-ID: <569999.patch.fc1336dccb4a@nixpkgs.nixlore.dev>
In-Reply-To: <569999@nixpkgs.nixlore.dev>
References: <569999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569999/commits/fc1336dccb4ab71ce795a7f7b1bbcf0379272293
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index 28a07e475d6a..e6b5f7be7436 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-10-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "8393e124afa318e8b4a639e4e66d51d0141278d5";
-    hash = "sha256-0PxShjpNbaafRTc8Li1l56Oq6t3yhyo8WdB8t1HcMgA=";
+    rev = "f073a5af73503e782ae2e01dc84d7904028e5203";
+    hash = "sha256-dj/NPGmoM7NFHW+EjKIw+dRPvuUAR7JiAHA3ywsQcik=";
   };
 
   makefile = "Makefile";
