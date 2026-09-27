From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fmsx: 0-unstable-2026-09-06 -> 0-unstable-2026-09-26
Date: Sun, 27 Sep 2026 23:56:40 +0000
Message-ID: <567702.patch.88c4c23f3d6e@nixpkgs.nixlore.dev>
In-Reply-To: <567702@nixpkgs.nixlore.dev>
References: <567702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567702/commits/88c4c23f3d6e5a4116ee19e148df5a0f2004f861
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fmsx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fmsx.nix b/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
index 8c4ab1cd4aae..7cd930deb2a6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fmsx";
-  version = "0-unstable-2026-09-06";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fmsx-libretro";
-    rev = "ee14f0df43765e399ca018ad2c2b3eaaf96785e7";
-    hash = "sha256-EKGFUo+AmS2sho9FDWD5Pxa/SWeBVrAK/5jqWsMfSrk=";
+    rev = "4de11755ce4f196ac1c8a7bb20bb4eccbc87a7d4";
+    hash = "sha256-yv/NizFz6m7j6PVY+S6egN9837Dq8YGZ3AWk3sRdOmg=";
   };
 
   makefile = "Makefile";
