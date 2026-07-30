From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.sameboy: 0-unstable-2026-04-20 -> 0-unstable-2026-07-23
Date: Thu, 30 Jul 2026 09:28:49 +0000
Message-ID: <547360.patch.8428565aad79@nixpkgs.nixlore.dev>
In-Reply-To: <547360@nixpkgs.nixlore.dev>
References: <547360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547360/commits/8428565aad790758a415cf378446f36f5132a38c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/sameboy.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/sameboy.nix b/pkgs/applications/emulators/libretro/cores/sameboy.nix
index a92d226dcede..5e34026501e8 100644
--- a/pkgs/applications/emulators/libretro/cores/sameboy.nix
+++ b/pkgs/applications/emulators/libretro/cores/sameboy.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "sameboy";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "sameboy";
-    rev = "06c184f0b186f161bcdfec50ebd604fe789ed04a";
-    hash = "sha256-sGEISpIGTHsUr4/DxMf5qxyTVdjmvWfqa2hUhj05jBA=";
+    rev = "aa158a889a48b538a0302873704a34577c8eb67d";
+    hash = "sha256-XVIPZsT4E1CQJnDHc+K4gmO2XVOaUxsoiasStcrf3tA=";
   };
 
   extraNativeBuildInputs = [
