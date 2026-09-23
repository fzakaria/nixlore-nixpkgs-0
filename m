From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-09-09 -> 0-unstable-2026-09-19
Date: Wed, 23 Sep 2026 11:53:54 +0000
Message-ID: <566160.patch.f3298149836b@nixpkgs.nixlore.dev>
In-Reply-To: <566160@nixpkgs.nixlore.dev>
References: <566160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566160/commits/f3298149836b34dee5439ea48a201344869d7050
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index a53c5d209fa9..28a07e475d6a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-09-09";
+  version = "0-unstable-2026-09-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "d3ac6c95f293a33b684402cf57fa56d9247d095a";
-    hash = "sha256-zQNlVWR/sTdcZDJhZM5KEG/hZjJexFyAVIPsHB+A+jA=";
+    rev = "8393e124afa318e8b4a639e4e66d51d0141278d5";
+    hash = "sha256-0PxShjpNbaafRTc8Li1l56Oq6t3yhyo8WdB8t1HcMgA=";
   };
 
   makefile = "Makefile";
