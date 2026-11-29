From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-11-16 -> 0-unstable-2026-11-27
Date: Sun, 29 Nov 2026 04:53:09 +0000
Message-ID: <594890.patch.f793a2d9c29a@nixpkgs.nixlore.dev>
In-Reply-To: <594890@nixpkgs.nixlore.dev>
References: <594890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594890/commits/f793a2d9c29abb8b3300bccd1ee50dda04d2f567
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 5daadd8dfa78..ae1840032422 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-11-16";
+  version = "0-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "4569658d24abcbfe6450b49fccacdc48e6d96580";
-    hash = "sha256-IFBtPZdVlUd3D4nwYt0nor8mC0Lhw+Uq/WUygxahC0k=";
+    rev = "640f716035a3386e0ed3d4e38f32398cfcbb7296";
+    hash = "sha256-VnsPIHzeg4pm/bxy21RUs6y/aDqaSG4J6LDkHK45rQ8=";
   };
 
   makefile = "Makefile";
