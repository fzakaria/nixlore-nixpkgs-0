From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae2021: 0-unstable-2026-11-09 -> 0-unstable-2026-12-02
Date: Wed, 09 Dec 2026 18:56:22 +0000
Message-ID: <599976.patch.e9d6c40f4f2a@nixpkgs.nixlore.dev>
In-Reply-To: <599976@nixpkgs.nixlore.dev>
References: <599976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599976/commits/e9d6c40f4f2a99b39001f2f0dd55db6b3bd312e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae2021.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
index 659752d7004c..c2bf65def0ac 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "puae2021";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "5dbac2bf90b2dddf9d3f8d5b2ccad0651f798c1d";
-    hash = "sha256-muHm7OHglvmMyNgGs0Y79P3bq1msqD3FlJjrHZNZ/aw=";
+    rev = "80a612b323d55d68fac818a5e147606585ea942a";
+    hash = "sha256-0GfZ7ZRJWALLwp1GrvGXPGroxAcEqquQbtL7FdndAAg=";
   };
 
   makefile = "Makefile";
