From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vba-next: 0-unstable-2026-07-21 -> 0-unstable-2026-08-31
Date: Sun, 06 Sep 2026 13:59:52 +0000
Message-ID: <560557.patch.54e6d933e7da@nixpkgs.nixlore.dev>
In-Reply-To: <560557@nixpkgs.nixlore.dev>
References: <560557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560557/commits/54e6d933e7da36cb3e5a3169dfcd81fd85068b8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vba-next.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vba-next.nix b/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
index 94cd4212aab6..45295688c314 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "vba-next";
-  version = "0-unstable-2026-07-21";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vba-next";
-    rev = "2b96fd3a77025f3083daf61126b1852d5e0eace7";
-    hash = "sha256-09KSCGlmHNrftX86CVUUAAIHiOpM+MpWwa+XOw3MrJA=";
+    rev = "788192f215ad0a1413f1625b40ebba3423fa0ade";
+    hash = "sha256-pxVno0flMRpdZiNeqOYZjjA7hzy6nmlwW0IbuLY6bFQ=";
   };
 
   meta = {
