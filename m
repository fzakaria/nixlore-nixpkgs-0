From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x: 0-unstable-2026-08-17 -> 0-unstable-2026-08-27
Date: Mon, 31 Aug 2026 09:01:52 +0000
Message-ID: <558305.patch.98a3f410a7a6@nixpkgs.nixlore.dev>
In-Reply-To: <558305@nixpkgs.nixlore.dev>
References: <558305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558305/commits/98a3f410a7a6e079c69c28648839db20430482f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
index c01c423a8ee1..eb4013ef9707 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2026-08-17";
+  version = "0-unstable-2026-08-27";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "2971061cf07fdc6fc7d18883edf4e648eb16a6d2";
-    hash = "sha256-OX//MXLRWRWNhl5YOoL6VyzPxBu4pVkUz7BWXscuNXM=";
+    rev = "a0420aef6a5df627c1ddd00495f3eb32b6ef8aa3";
+    hash = "sha256-2Ps/NM94/WkN5QuxXr85YCldoa7nrQMTG4+laCrGkqc=";
   };
 
   makefile = "Makefile";
