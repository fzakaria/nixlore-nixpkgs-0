From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.opera: 0-unstable-2026-11-17 -> 0-unstable-2026-11-30
Date: Sun, 06 Dec 2026 20:16:14 +0000
Message-ID: <598442.patch.ab1bf6b02454@nixpkgs.nixlore.dev>
In-Reply-To: <598442@nixpkgs.nixlore.dev>
References: <598442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598442/commits/ab1bf6b024548f033013f8c1383f899c99538dd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index 6b1c0e51c060..d50cd4657ad2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "e01f1dc83e325596b2d09e7f286b0219459433e6";
-    hash = "sha256-LQPZWs2o7SnnO97+jyvAiQZhOM6kl41AD56XYtm5NQM=";
+    rev = "973f5dd1b9a85b9631c837c3de91bfac976487c7";
+    hash = "sha256-MiV487u0oXiRr3v3dLa4ao9INHVj2z0eng2i3dkZKN8=";
   };
 
   makefile = "Makefile";
