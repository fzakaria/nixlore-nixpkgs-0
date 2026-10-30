From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: 5.2.2 -> 5.2.3
Date: Fri, 30 Oct 2026 18:13:34 +0000
Message-ID: <581066.patch.c67bd67218d8@nixpkgs.nixlore.dev>
In-Reply-To: <581066@nixpkgs.nixlore.dev>
References: <581066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581066/commits/c67bd67218d8a4c7eba8b8ba796bd82b64afc885
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 34b3b8713c62..64e8d02e2265 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -125,7 +125,7 @@ in
 
 stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "5.2.2";
+  version = "5.2.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -133,7 +133,7 @@ stdenv'.mkDerivation (finalAttrs: {
   src = fetchzip {
     name = "source";
     url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
-    hash = "sha256-r4XT6ZoVwMXieauP5jOC0DdfNOilTmkGu8JPMAFjuDs=";
+    hash = "sha256-umFiI2GnG54t9LQAKUpC2ZHVeq+oN5xmpOf4H+nql6M=";
   };
 
   patches = [
