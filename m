From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.irogb: 0-unstable-2026-10-01 -> 0-unstable-2026-10-29
Date: Mon, 16 Nov 2026 00:55:15 +0000
Message-ID: <588830.patch.5c5207843844@nixpkgs.nixlore.dev>
In-Reply-To: <588830@nixpkgs.nixlore.dev>
References: <588830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588830/commits/5c5207843844fdb69d84b04cdff70d9d08208b84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/irogb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/irogb.nix b/pkgs/by-name/li/libretroPackages/cores/irogb.nix
index dd2ec4d2c657..9bead910e082 100644
--- a/pkgs/by-name/li/libretroPackages/cores/irogb.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/irogb.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "irogb";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "alexsutila";
     repo = "irogb";
-    rev = "7b6bb9b1f9cbf04e49eea0dc89c54635c2b54056";
-    hash = "sha256-mzWWGRc/NSHTX09GXUvwCJw0oKBXWS40E65KzkgXf5c=";
+    rev = "430917297bbe5d5fdcbcc29aee7e03fc5b670fd9";
+    hash = "sha256-m3O3+9a3fL0CpqVhXCOnSbYQXbW+y0ICsN6y/m3I3T0=";
   };
 
   # Top level makefile invokes `cmake` for each build target
