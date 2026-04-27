From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-video-nv: 2.1.23 -> 2.1.24
Date: Mon, 27 Apr 2026 18:05:01 +0000
Message-ID: <514121.patch.c97e6fddc534@nixpkgs.nixlore.dev>
In-Reply-To: <514121@nixpkgs.nixlore.dev>
References: <514121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514121/commits/c97e6fddc534bbd929b3c3db6bea49c5dc1cacbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-video-nv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-video-nv/package.nix b/pkgs/by-name/xf/xf86-video-nv/package.nix
index f06b600aab25..96fb9e0955b4 100644
--- a/pkgs/by-name/xf/xf86-video-nv/package.nix
+++ b/pkgs/by-name/xf/xf86-video-nv/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-video-nv";
-  version = "2.1.23";
+  version = "2.1.24";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-video-nv";
     tag = "xf86-video-nv-${finalAttrs.version}";
-    hash = "sha256-8I7PnxOPXrUv0Ezj1H2qgUQdRDE99znSqUaieP6Pu8s=";
+    hash = "sha256-JEEDB3x8AD5pKHvHAfwQ263Lw2Ex61LcY3tHailCydo=";
   };
 
   strictDeps = true;
