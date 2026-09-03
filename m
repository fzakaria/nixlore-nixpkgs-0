From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-08-06 -> 0-unstable-2026-09-01
Date: Thu, 03 Sep 2026 14:35:45 +0000
Message-ID: <559541.patch.6070027a55c9@nixpkgs.nixlore.dev>
In-Reply-To: <559541@nixpkgs.nixlore.dev>
References: <559541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559541/commits/6070027a55c99afc1b14f103e5127e6c78840880
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index 7425285019b9..9722001a3417 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "ef1f64b7023bc511858e96b8961f99c18a09f112";
-    hash = "sha256-BW53MDOnHc2AwbphywZw4AK1+X/bA5RIDl3Ae3OSQpM=";
+    rev = "1dfe2390661448ec148aeac4c85c9152c6e7441b";
+    hash = "sha256-z7fzco9ycwIvG5D/fJVtbl7x34i9YRvD5p8AOrXjI0s=";
   };
 
   makefile = "Makefile";
