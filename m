From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.o2em: 0-unstable-2026-04-20 -> 0-unstable-2026-07-21
Date: Sun, 06 Sep 2026 07:01:49 +0000
Message-ID: <560446.patch.0a688e5844e0@nixpkgs.nixlore.dev>
In-Reply-To: <560446@nixpkgs.nixlore.dev>
References: <560446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560446/commits/0a688e5844e0c79787ae33b27259c766ac620005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/o2em.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/o2em.nix b/pkgs/by-name/li/libretroPackages/cores/o2em.nix
index 1b5d66d9b473..69a97ed4021e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/o2em.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/o2em.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "o2em";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-o2em";
-    rev = "e03d3be88f79fe940b933e53f1515d97313f6c59";
-    hash = "sha256-OSW81RXyXbv4s6hGDdQwE0FEk6xeeA0SM3d47M+mQVw=";
+    rev = "679d6fec04963f6e70a7ec217e3d0ebb1fe472fc";
+    hash = "sha256-s09Enxt3ziiAITNWk6FVgOblE2T2t1UjyI2TFbl3LtQ=";
   };
 
   makefile = "Makefile";
