From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-10-11 -> 0-unstable-2026-10-14
Date: Fri, 23 Oct 2026 13:37:31 +0000
Message-ID: <577869.patch.1e6361e12454@nixpkgs.nixlore.dev>
In-Reply-To: <577869@nixpkgs.nixlore.dev>
References: <577869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577869/commits/1e6361e124546337cd9a98c678d2215bb30e2bde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index 1f141dd07fb3..4bf8f1a267f9 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-10-11";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "135dfa6dfda5e7603d61e751b9ddd0cc42546bc3";
-    hash = "sha256-cBowNS0fYJhwcJ0dpNnAYJ9qPt1xLWiGnPgQYpVSPyM=";
+    rev = "06a8949e0b3cf60e3a38a374b1426bf40fccb9a0";
+    hash = "sha256-vh7voFaYu1KVCDKIiUEMKTc1aVmD6XVU/YvkWQKknsk=";
   };
 
   makefile = "Makefile";
