From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.genesis-plus-gx: 0-unstable-2026-11-23 -> 0-unstable-2026-11-25
Date: Fri, 04 Dec 2026 01:36:27 +0000
Message-ID: <597293.patch.c177074eacba@nixpkgs.nixlore.dev>
In-Reply-To: <597293@nixpkgs.nixlore.dev>
References: <597293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597293/commits/c177074eacba629500e6f18d32c88b4a47f762dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
index 64078acf06f9..a19e156a1f33 100644
--- a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "0-unstable-2026-11-23";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "Genesis-Plus-GX";
-    rev = "099c962e7374eb84cae9bba180c9e0e49e767b40";
-    hash = "sha256-WP2e32TodVLoDAk0EChSM2dn1SNOvmsYnx+8IktEFMM=";
+    rev = "51348f65738b0c75f4b8b4488fbc67645e3769af";
+    hash = "sha256-dDkUm2SJv30MVd2KXcSL0Bj0bf0x/DrwG7JkrOF7hLk=";
   };
 
   meta = {
