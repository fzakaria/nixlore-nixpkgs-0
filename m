From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ycm-cmake-modules: 0.18.6 -> 0.18.7
Date: Mon, 16 Nov 2026 12:05:48 +0000
Message-ID: <588982.patch.4b45e12f9009@nixpkgs.nixlore.dev>
In-Reply-To: <588982@nixpkgs.nixlore.dev>
References: <588982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588982/commits/4b45e12f90099f77f0318f16750558cd121924bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycm-cmake-modules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yc/ycm-cmake-modules/package.nix b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
index 2d6b861a6b77..996578efe340 100644
--- a/pkgs/by-name/yc/ycm-cmake-modules/package.nix
+++ b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ycm-cmake-modules";
-  version = "0.18.6";
+  version = "0.18.7";
   src = fetchFromGitHub {
     owner = "robotology";
     repo = "ycm-cmake-modules";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fU9MreKdyWySfBVqiVw0sY1XjpaCuygQE0k/LWPGU7g=";
+    hash = "sha256-HbDL7Tng1Dglp0C5kcPFo1z0JtfKSpAoBD1BxecHmFs=";
   };
 
   nativeBuildInputs = [ cmake ];
