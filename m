From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mgba: 0-unstable-2026-09-16 -> 0-unstable-2026-12-01
Date: Sat, 05 Dec 2026 14:23:37 +0000
Message-ID: <597946.patch.54a8ab89b7cf@nixpkgs.nixlore.dev>
In-Reply-To: <597946@nixpkgs.nixlore.dev>
References: <597946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597946/commits/54a8ab89b7cf6fd77edef9bcf8823dd198740da7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mgba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mgba.nix b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
index ba3b3fcf058d..3d565c214844 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mgba.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "0-unstable-2026-09-16";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mgba";
-    rev = "7a12d6d4b9acb14c0ae62c9166b6a2f3d08007f6";
-    hash = "sha256-wjoiZnAIG1L6Sox8HLCPLwrAm2c3XJNNoPn3aftUEBw=";
+    rev = "1cf9aba08f86ce07e855cb255bfc254c56e24cd8";
+    hash = "sha256-AOzEKC47/ogD1s+brPIKTDwL4ZxXRHJxK0unrjGbSB0=";
   };
 
   extraNativeBuildInputs = [ cmake ];
