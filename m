From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-09-18 -> 0-unstable-2026-09-25
Date: Wed, 30 Sep 2026 15:53:16 +0000
Message-ID: <568717.patch.d016e05d212f@nixpkgs.nixlore.dev>
In-Reply-To: <568717@nixpkgs.nixlore.dev>
References: <568717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568717/commits/d016e05d212f39f1f70ad4305fded86ff50d5e79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index 65a0bfb67259..8cf2da22b91b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-09-18";
+  version = "0-unstable-2026-09-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "92578fdc9445f61dd376138329a938e01d8ba50e";
-    hash = "sha256-PBBSAz6hMioHZTOeAspoxjf7Cz/bcr3ppEYqkGcIlz4=";
+    rev = "8f00f500912a847062de432e38765c7285483e62";
+    hash = "sha256-xUOH7Dbm1BW+sCUFOCP6lJnWYi9dMlCRHbYU1ngvYkM=";
   };
 
   makefile = "Makefile";
