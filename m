From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-saturn: 0-unstable-2026-10-21 -> 0-unstable-2026-11-02
Date: Fri, 06 Nov 2026 20:04:08 +0000
Message-ID: <584141.patch.dae4eae944b1@nixpkgs.nixlore.dev>
In-Reply-To: <584141@nixpkgs.nixlore.dev>
References: <584141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584141/commits/dae4eae944b1c16f5a002916bc8c95a639067ff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index be051f9e66f3..1d58dc56d714 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "0-unstable-2026-10-21";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-saturn-libretro";
-    rev = "d0d841784845da0278a9a49554cc4cc01597ee2c";
-    hash = "sha256-feWcdU2/OA7JORC22umj0c9Jw4AFswIoukEAPTIGe9Q=";
+    rev = "30f4c12072d265c9e553dcb29386059114945dea";
+    hash = "sha256-cWNFqYcS02LCv1lq1v4lt0duOZIIzbd8I+2lLHUGkMA=";
   };
 
   makefile = "Makefile";
