From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-10-14 -> 0-unstable-2026-10-31
Date: Wed, 04 Nov 2026 11:03:55 +0000
Message-ID: <583144.patch.4a6c6f6d77f7@nixpkgs.nixlore.dev>
In-Reply-To: <583144@nixpkgs.nixlore.dev>
References: <583144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583144/commits/4a6c6f6d77f748b863c4a610ce77ce61964c2434
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index 4bf8f1a267f9..9d556de69838 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-10-14";
+  version = "0-unstable-2026-10-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "06a8949e0b3cf60e3a38a374b1426bf40fccb9a0";
-    hash = "sha256-vh7voFaYu1KVCDKIiUEMKTc1aVmD6XVU/YvkWQKknsk=";
+    rev = "f1e02d12664834536edbf7352995a3d0cd1caef4";
+    hash = "sha256-Ezfy+VGCPfxAvXw95CMuvqZHWJ3WYPfbjvHmEp7rjOw=";
   };
 
   makefile = "Makefile";
