From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-11-20 -> 0-unstable-2026-11-27
Date: Wed, 02 Dec 2026 07:44:16 +0000
Message-ID: <596466.patch.a3d6341da63b@nixpkgs.nixlore.dev>
In-Reply-To: <596466@nixpkgs.nixlore.dev>
References: <596466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596466/commits/a3d6341da63b1369deb71ebf64064256ac9fdb4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index 66a4d8b90272..b056150ac8b4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "fb70b69a1aef1f60d9fc139ab7df34a5742ccdfd";
-    hash = "sha256-GohXMowid1hsZfB11gddgB3k9AgmKavDdl2h2u7RH6I=";
+    rev = "b76bfc5f3ea1e4894aa4dda5682cb3326d977921";
+    hash = "sha256-jnIqnViP2HXp2U1rYvYLFgugbF2R3+XYg3Yq9MHsKh8=";
   };
 
   extraBuildInputs = lib.optionals withHw [
