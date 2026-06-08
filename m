From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] libretro.vba-next: 0-unstable-2026-05-14 -> 0-unstable-2026-06-06
Date: Mon, 08 Jun 2026 20:06:46 +0000
Message-ID: <529644.patch.357da0c39940@nixpkgs.nixlore.dev>
In-Reply-To: <529644@nixpkgs.nixlore.dev>
References: <529644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529644/commits/357da0c399402cb00ce73ec303fbd81acc3c1838
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/vba-next.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/vba-next.nix b/pkgs/applications/emulators/libretro/cores/vba-next.nix
index 9bf4af085f2e..a9a207d71dd6 100644
--- a/pkgs/applications/emulators/libretro/cores/vba-next.nix
+++ b/pkgs/applications/emulators/libretro/cores/vba-next.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "vba-next";
-  version = "0-unstable-2026-05-14";
+  version = "0-unstable-2026-06-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vba-next";
-    rev = "f04b19879d929730d199649c5c40b75b1f15b549";
-    hash = "sha256-Mv+vg0NyX1F7u8cRDpwduD+UZfCHKlcSUmB3bQGjCn8=";
+    rev = "349b57c6442af56248433c114500a460ef9bfd8c";
+    hash = "sha256-46ps2P1a8pa9vcZ7Saz8Mh+w5e2lEWjIRAw5WQh1BjQ=";
   };
 
   meta = {
