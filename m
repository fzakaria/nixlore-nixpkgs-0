From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2010: 0-unstable-2026-09-13 -> 0-unstable-2026-09-21
Date: Wed, 23 Sep 2026 21:59:58 +0000
Message-ID: <566333.patch.3d9c99b9f316@nixpkgs.nixlore.dev>
In-Reply-To: <566333@nixpkgs.nixlore.dev>
References: <566333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566333/commits/3d9c99b9f31666ca8bfe77870c8a765a1d372dbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
index 35fe87caab9a..9b47765a52df 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "snes9x2010";
-  version = "0-unstable-2026-09-13";
+  version = "0-unstable-2026-09-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2010";
-    rev = "38fe97c000ac3f2ea92e929dc24c25fcec0bc567";
-    hash = "sha256-9Iu5v9Vd7iiqeBhE4VM57tslgU0Ldk80hB08uLV3D0U=";
+    rev = "fe690dd321fa5a46b5234a2bde089d2518c62b0e";
+    hash = "sha256-OdGb5tZ5bfcncruGKFBdEgbp44qGeXTI2qIEsq5H9Ck=";
   };
 
   makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
