From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2002: 0-unstable-2026-06-25 -> 0-unstable-2026-09-21
Date: Sun, 13 Sep 2026 16:32:42 +0000
Message-ID: <562943.patch.872dd5c85bee@nixpkgs.nixlore.dev>
In-Reply-To: <562943@nixpkgs.nixlore.dev>
References: <562943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562943/commits/872dd5c85beee026849b85ba1ef6647328c43657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix
index cd9e77f643a5..23b5124b9f47 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x2002";
-  version = "0-unstable-2026-06-25";
+  version = "0-unstable-2026-09-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2002";
-    rev = "5bd8bd6d449be8a2ef7909e1aeb2bd8c9c0da8cb";
-    hash = "sha256-iqhmSJzWqr5HgtY9q+kBb/xB6njvG3M2SePXdRszqqc=";
+    rev = "6ffbf9ef4f0063e1f1b78a40d10c50fc52f2524c";
+    hash = "sha256-n+d98dLgfaGZ3XT7as/H5n8Qs5StfafYzH9BDKbw49M=";
   };
 
   makefile = "Makefile";
