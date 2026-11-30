From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-11-09 -> 0-unstable-2026-11-28
Date: Mon, 30 Nov 2026 17:10:33 +0000
Message-ID: <595674.patch.4dd29f839108@nixpkgs.nixlore.dev>
In-Reply-To: <595674@nixpkgs.nixlore.dev>
References: <595674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595674/commits/4dd29f83910838c3e9090a6cb9aff96f66ff7d1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index e1a6b9e9c2b5..e0d833434611 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "76cde0b2cc4e52106618f2cc5d9d1112d9205c89";
-    hash = "sha256-taVseLw61F/qmSj7Mpoll/h9mxf5mAcW8nCSsy47dBg=";
+    rev = "9dba3735d988a857a596cabcc0281ad20bcc90e4";
+    hash = "sha256-1VHDhLErBtWrJ7epCw9ZjKQLSr/AWExGV5NVn7zelAU=";
   };
 
   makefile = "Makefile";
