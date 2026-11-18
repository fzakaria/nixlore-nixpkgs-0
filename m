From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003: 0-unstable-2026-09-26 -> 0-unstable-2026-11-17
Date: Wed, 18 Nov 2026 23:51:29 +0000
Message-ID: <590162.patch.9fa80122bb63@nixpkgs.nixlore.dev>
In-Reply-To: <590162@nixpkgs.nixlore.dev>
References: <590162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590162/commits/9fa80122bb637e0facbd65b1d106b837ba43aa55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
index 18168c622972..6547787a7461 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-libretro";
-    rev = "b9ac708f922386a0ae1f2379dbb31b60d7ec7b25";
-    hash = "sha256-idaH5SQKuM1MLTHn3qhmgGixD/Vb4Ai2OEsGNRz9A5Q=";
+    rev = "07f262e5d6714fc689e0c634010137d09379b462";
+    hash = "sha256-G+/EWrsPP0yBUa93yvaM78cYaJsR278AdzFhIAnfCCI=";
   };
 
   # Fix build with GCC 14
