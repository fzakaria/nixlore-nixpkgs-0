From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.m2000: 0-unstable-2026-08-21 -> 0-unstable-2026-10-31
Date: Tue, 03 Nov 2026 18:40:10 +0000
Message-ID: <582786.patch.2b250e39494e@nixpkgs.nixlore.dev>
In-Reply-To: <582786@nixpkgs.nixlore.dev>
References: <582786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582786/commits/2b250e39494e642d88839bee86a00a1846cb87c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/m2000.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/m2000.nix b/pkgs/by-name/li/libretroPackages/cores/m2000.nix
index 981b72a37c1a..e40a64f7a1da 100644
--- a/pkgs/by-name/li/libretroPackages/cores/m2000.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/m2000.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "m2000";
-  version = "0-unstable-2026-08-21";
+  version = "0-unstable-2026-10-31";
 
   src = fetchFromGitHub {
     owner = "p2000t";
     repo = "M2000";
-    rev = "da0b8cbef2007c907f5db2166847c3209643865d";
-    hash = "sha256-GxWUMJgEvz6p3JYRJ2Xo02HHupo+hT/noc7pwzjMUNE=";
+    rev = "dd0e04b12526e79ffd4dec27ba8969f36a627e9d";
+    hash = "sha256-bbkNbrWMspKQQrO6P3irpeD42MgjwZ9EED/88rilHYs=";
   };
 
   sourceRoot = "source/src/libretro";
