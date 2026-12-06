From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mrboom: 0-unstable-2026-06-25 -> 0-unstable-2026-12-03
Date: Sun, 06 Dec 2026 07:25:34 +0000
Message-ID: <598233.patch.c8ad1d7f02cb@nixpkgs.nixlore.dev>
In-Reply-To: <598233@nixpkgs.nixlore.dev>
References: <598233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598233/commits/c8ad1d7f02cb91e6d5d42a7118d7eae24c02f820
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mrboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mrboom.nix b/pkgs/by-name/li/libretroPackages/cores/mrboom.nix
index b9511a31b347..821163122f96 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mrboom.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mrboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "mrboom";
-  version = "0-unstable-2026-06-25";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "Javanaise";
     repo = "mrboom-libretro";
-    rev = "40ac32020b540c4bb418c7d798a990932a65da04";
-    hash = "sha256-Iirhd/Z/7ouTejoG6K87iGIsfTgKbThWv2QjlItcf94=";
+    rev = "92d4edc59cfb2ee184c34bc7ebbe97eb3dbbefd2";
+    hash = "sha256-mBi7R+wJLZdWw5QV7UH7SagL9dKHXo7p+yiDginLr2o=";
     fetchSubmodules = true;
   };
 
