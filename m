From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.m2000: 0-unstable-2026-03-31 -> 0-unstable-2026-08-21
Date: Sat, 19 Sep 2026 23:31:39 +0000
Message-ID: <565072.patch.ff7954bdc933@nixpkgs.nixlore.dev>
In-Reply-To: <565072@nixpkgs.nixlore.dev>
References: <565072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565072/commits/ff7954bdc9336f27c078a5e78a22b6c9d7ba3153
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/m2000.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/m2000.nix b/pkgs/by-name/li/libretroPackages/cores/m2000.nix
index f479d23949fc..981b72a37c1a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/m2000.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/m2000.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "m2000";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "p2000t";
     repo = "M2000";
-    rev = "60e12fe9ee07f024b5a0d569ddf6ad8efbffcd4b";
-    hash = "sha256-MnqeoQJ/JWdQ7VjuxLVliK65bnWwAc5slqNzr8visTU=";
+    rev = "da0b8cbef2007c907f5db2166847c3209643865d";
+    hash = "sha256-GxWUMJgEvz6p3JYRJ2Xo02HHupo+hT/noc7pwzjMUNE=";
   };
 
   sourceRoot = "source/src/libretro";
