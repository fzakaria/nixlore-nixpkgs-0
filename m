From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-11-22 -> 0-unstable-2026-12-02
Date: Wed, 02 Dec 2026 18:36:21 +0000
Message-ID: <596746.patch.16f528e8c761@nixpkgs.nixlore.dev>
In-Reply-To: <596746@nixpkgs.nixlore.dev>
References: <596746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596746/commits/16f528e8c761aa8eaad0e40febb3a178de4833a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index 5ec6ae2e17b1..3f740e9c2f14 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-11-22";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "105342d53fc181493cd372c8f1ebf5c49621ed1a";
-    hash = "sha256-sMbv3q5dOHjUYWX5kgwC/xcwFh8ANrR8q7D1tokDLdg=";
+    rev = "ecd369ff8dc5f41c450b88ef11bc0aed091bb064";
+    hash = "sha256-V3BtZR10f8PET/hUB9F1Y30lEIoNY0/VmpBq6iGtUic=";
     fetchSubmodules = true;
   };
 
