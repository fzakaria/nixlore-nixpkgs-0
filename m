From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] art: 1.26.9 -> 1.26.11
Date: Thu, 15 Oct 2026 21:19:46 +0000
Message-ID: <574613.patch.13050dc5680b@nixpkgs.nixlore.dev>
In-Reply-To: <574613@nixpkgs.nixlore.dev>
References: <574613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574613/commits/13050dc5680b9cc0b93984be2be108cc973eab03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index d3414bb8096e..c47a6f717b3e 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -39,13 +39,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "art";
-  version = "1.26.9";
+  version = "1.26.11";
 
   src = fetchFromGitHub {
     owner = "artraweditor";
     repo = "ART";
     tag = finalAttrs.version;
-    hash = "sha256-C4mA16FX+3LUeGtDaJnQdcVFoKpPGC4asYv0GKjbTJo=";
+    hash = "sha256-K8cnAnYbRKzEIoo98QsWn4Z4Sstnr2rAsB5+OZoTb+8=";
   };
 
   # Fix the build with CMake 4.
