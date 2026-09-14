From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2026-08-20 -> 0-unstable-2026-09-04
Date: Mon, 14 Sep 2026 12:53:31 +0000
Message-ID: <563201.patch.159c3573f7a2@nixpkgs.nixlore.dev>
In-Reply-To: <563201@nixpkgs.nixlore.dev>
References: <563201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563201/commits/159c3573f7a2d3ee9c55169a6175837f1293722d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index 70e32ada318d..e01e337e7bdb 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2026-08-20";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "24cffe763621b164fc10be2ae3660f140be25182";
-    hash = "sha256-Gfdpt2R83SOZsD1iPYk6IWPmTEjmQdfdb2xMXSufF6c=";
+    rev = "4fc9a9312baaf34963847f884961ad9793fbbc1d";
+    hash = "sha256-X/5zagYp2ma2HkIG46ttDrcElQ8695FvvKeDb6EDOvY=";
     fetchSubmodules = true;
   };
 
