From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] libretro.stella: 0-unstable-2026-11-27 -> 0-unstable-2026-12-08
Date: Wed, 09 Dec 2026 16:42:45 +0000
Message-ID: <599916.patch.8a128c30ecd6@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/8a128c30ecd69462bd719624a3a8f31b67c35305
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index ae1840032422..4dd0785a055e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-11-27";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "640f716035a3386e0ed3d4e38f32398cfcbb7296";
-    hash = "sha256-VnsPIHzeg4pm/bxy21RUs6y/aDqaSG4J6LDkHK45rQ8=";
+    rev = "e56fc97f2cfa285186e8e5bf8c3a1c849f43a026";
+    hash = "sha256-7H07/gd+EAyZZcrIjLeRXBLSk/T/1Owttz/z6Cuym9o=";
   };
 
   makefile = "Makefile";
