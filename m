From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.opera: 0-unstable-2026-11-09 -> 0-unstable-2026-11-17
Date: Thu, 26 Nov 2026 17:59:59 +0000
Message-ID: <593746.patch.0836acfd2663@nixpkgs.nixlore.dev>
In-Reply-To: <593746@nixpkgs.nixlore.dev>
References: <593746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593746/commits/0836acfd2663d5bf6db19841ca572e184d8c67c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index bcf21dee0383..6b1c0e51c060 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "595fd1db7d5bf0d3ca63d2292854d587ddcfa94b";
-    hash = "sha256-zC1ynUdY6y0eTBFEcm3AxGQoajU3/nFbjXp2FWyZjUU=";
+    rev = "e01f1dc83e325596b2d09e7f286b0219459433e6";
+    hash = "sha256-LQPZWs2o7SnnO97+jyvAiQZhOM6kl41AD56XYtm5NQM=";
   };
 
   makefile = "Makefile";
