From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prboom: 0-unstable-2026-09-08 -> 0-unstable-2026-09-15
Date: Sat, 19 Sep 2026 17:36:15 +0000
Message-ID: <564993.patch.1c09874aaf9c@nixpkgs.nixlore.dev>
In-Reply-To: <564993@nixpkgs.nixlore.dev>
References: <564993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564993/commits/1c09874aaf9c8ccca26e0f3e1203c107d388074f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/prboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/prboom.nix b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
index 7a0ed33669b7..bc7e03a25c05 100644
--- a/pkgs/by-name/li/libretroPackages/cores/prboom.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "0-unstable-2026-09-08";
+  version = "0-unstable-2026-09-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-prboom";
-    rev = "ddea2c6c041f7790c7bcf1dc3c1fe73b6cff0516";
-    hash = "sha256-Gjog5egR49CqERDHMgxDhWE2OQeDZd57NpJ5c/jSOx4=";
+    rev = "d20300de2d32e5b8e8b0a0f15b1e1a889583d248";
+    hash = "sha256-56A6JEOoorKi2yitpVk+iXCzZLAkjzYM3jcxPqOtuXE=";
   };
 
   makefile = "Makefile";
