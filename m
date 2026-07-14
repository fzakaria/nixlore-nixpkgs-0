From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkbutils: 1.0.6 -> 1.0.7
Date: Tue, 14 Jul 2026 18:59:54 +0000
Message-ID: <541910.patch.5b630e612144@nixpkgs.nixlore.dev>
In-Reply-To: <541910@nixpkgs.nixlore.dev>
References: <541910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541910/commits/5b630e6121440d9f2bc9c45f587197faf06517a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkbutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xkbutils/package.nix b/pkgs/by-name/xk/xkbutils/package.nix
index b482caf4b204..4df9a4f93fcc 100644
--- a/pkgs/by-name/xk/xkbutils/package.nix
+++ b/pkgs/by-name/xk/xkbutils/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xkbutils";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xkbutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-MaK77h4JzLoB3pKJe49UC1Rd6BLzGNMd4HvTpade4l4=";
+    hash = "sha256-Xze+DuMa2hFEFXgMViY4obTwOzheVkSZJ78NVmV4eiY=";
   };
 
   strictDeps = true;
