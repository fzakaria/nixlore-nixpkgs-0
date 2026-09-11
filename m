From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-08-31 -> 0-unstable-2026-09-10
Date: Fri, 11 Sep 2026 14:08:12 +0000
Message-ID: <562301.patch.072348e25657@nixpkgs.nixlore.dev>
In-Reply-To: <562301@nixpkgs.nixlore.dev>
References: <562301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562301/commits/072348e256575c3afdba1839f050ff82514ca887
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 735a9efa3c5b..9719254d2678 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-08-31";
+  version = "0-unstable-2026-09-10";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "8cf47460afc2732e9d4a17e72d1e4830e7a7fa6e";
-    hash = "sha256-ppVJiiLf/GvdunIFRl4czqCr3/Rd+rpirRBjdVH38mk=";
+    rev = "c65c845c8686c81698ffbd2fc9dfc5ccea5b32a1";
+    hash = "sha256-K1mHkL3kH8y/oGQoVGRwYXt5Xb/O3r+45+uvCYXyWpc=";
   };
 
   makefile = "Makefile";
