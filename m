From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-08-21 -> 0-unstable-2026-08-28
Date: Mon, 31 Aug 2026 23:23:14 +0000
Message-ID: <558618.patch.4f45db2e214f@nixpkgs.nixlore.dev>
In-Reply-To: <558618@nixpkgs.nixlore.dev>
References: <558618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558618/commits/4f45db2e214f7702e589f5dc32e4775ea3092fc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index 9e0cd0bee502..60e2912b3038 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-08-21";
+  version = "0-unstable-2026-08-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "bebe2b13a840fbfd45cb501f5cd0efe01bdb1735";
-    hash = "sha256-z30s5uYhqBht7ZviljAu5WZlOCTS9sYqWBD2/hbWUbs=";
+    rev = "2f623abd033257b969370b73d9da982dcb0c3fdd";
+    hash = "sha256-rGtmnfOh2IZBYS69/xtiwqNegtYV0GcKI3VB3cQ/r74=";
   };
 
   makefile = "Makefile";
