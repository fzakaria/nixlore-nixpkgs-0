From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-10-03 -> 0-unstable-2026-10-30
Date: Sat, 07 Nov 2026 10:32:46 +0000
Message-ID: <584371.patch.deb31511a194@nixpkgs.nixlore.dev>
In-Reply-To: <584371@nixpkgs.nixlore.dev>
References: <584371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584371/commits/deb31511a1946165f3aebdc0bb9c0a5d7e9574c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index 1d3d70329373..493954c2a880 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-10-03";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "f63b56688f3133a2bb17499db9eebb7ab81df5f5";
-    hash = "sha256-c0p/id/imkmau/9X6MwomjBSBZ1sbYqv8sJ8NpJuz+g=";
+    rev = "5ebe7d333ab15be57a9dde5f46c29a5bbd5f44f8";
+    hash = "sha256-faDEBBp24kHphjHWh6enXxVfagBtAOx9eJc1xU++lIc=";
   };
 
   makefile = "Makefile";
