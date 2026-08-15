From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.hatari: 0-unstable-2026-07-31 -> 0-unstable-2026-08-11
Date: Sat, 15 Aug 2026 10:58:21 +0000
Message-ID: <552948.patch.4329ca86a57d@nixpkgs.nixlore.dev>
In-Reply-To: <552948@nixpkgs.nixlore.dev>
References: <552948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552948/commits/4329ca86a57da1d7b09341190102a39994e73a7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/hatari.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/hatari.nix b/pkgs/applications/emulators/libretro/cores/hatari.nix
index 3e05beef2b68..aa24a2df2c3d 100644
--- a/pkgs/applications/emulators/libretro/cores/hatari.nix
+++ b/pkgs/applications/emulators/libretro/cores/hatari.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-07-31";
+  version = "0-unstable-2026-08-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "92e2874e664be40e1b51b97e0ff925a1aa917f22";
-    hash = "sha256-TwPlz/H0FKHI0wELj5gYTTL2RJIQOwLLIe+UktK3XXI=";
+    rev = "24e7bd744f24f20b464385f365a3850c269bd140";
+    hash = "sha256-qUhhzbZeqrSsM6xPtohO0wnrcuCMIv0wdLezgpg6/6U=";
   };
 
   extraNativeBuildInputs = [ which ];
