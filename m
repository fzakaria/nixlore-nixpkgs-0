From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-psx: 0-unstable-2026-11-01 -> 0-unstable-2026-11-20
Date: Sun, 22 Nov 2026 05:25:01 +0000
Message-ID: <591595.patch.f6e355f3b50c@nixpkgs.nixlore.dev>
In-Reply-To: <591595@nixpkgs.nixlore.dev>
References: <591595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591595/commits/f6e355f3b50ca7ac9318086a755fc4df2e4b2671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
index d8c1879d5ed7..66a4d8b90272 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-psx.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-psx-libretro";
-    rev = "71ee81e77acd49296ecf4a683f5a61568ba80bf9";
-    hash = "sha256-bWwtD3vFFcmPKdHL1l1gLKeBWVPuf7HwkDHoksfb4i8=";
+    rev = "fb70b69a1aef1f60d9fc139ab7df34a5742ccdfd";
+    hash = "sha256-GohXMowid1hsZfB11gddgB3k9AgmKavDdl2h2u7RH6I=";
   };
 
   extraBuildInputs = lib.optionals withHw [
