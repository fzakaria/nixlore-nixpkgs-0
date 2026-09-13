From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2010: 0-unstable-2026-08-16 -> 0-unstable-2026-09-13
Date: Sun, 13 Sep 2026 17:19:42 +0000
Message-ID: <562956.patch.22fae6f8ac5f@nixpkgs.nixlore.dev>
In-Reply-To: <562956@nixpkgs.nixlore.dev>
References: <562956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562956/commits/22fae6f8ac5f21dbbad5c053573d1c85bec2f75e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
index efa29cb2a124..35fe87caab9a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "snes9x2010";
-  version = "0-unstable-2026-08-16";
+  version = "0-unstable-2026-09-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2010";
-    rev = "7db129b1ecdccb38cb4d7184bcbed39beed79656";
-    hash = "sha256-KvUseE8hYMv8W73gBYgzoFq5wklHHzU7B1DttBQS+yQ=";
+    rev = "38fe97c000ac3f2ea92e929dc24c25fcec0bc567";
+    hash = "sha256-9Iu5v9Vd7iiqeBhE4VM57tslgU0Ldk80hB08uLV3D0U=";
   };
 
   makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
