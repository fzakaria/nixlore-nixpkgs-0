From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiconvReal: 1.19 -> 1.19.1
Date: Sun, 01 Nov 2026 02:05:16 +0000
Message-ID: <581615.patch.498e93c8e850@nixpkgs.nixlore.dev>
In-Reply-To: <581615@nixpkgs.nixlore.dev>
References: <581615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581615/commits/498e93c8e850be41be037f56b2e45a99ce038833
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libiconv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 2e24e6a509e0..8da982b1dbd1 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libiconv";
-  version = "1.19";
+  version = "1.19.1";
 
   src = fetchurl {
     url = "mirror://gnu/libiconv/libiconv-${finalAttrs.version}.tar.gz";
-    hash = "sha256-iN2WqMBGTsoUT8eRrmDNMc2O54Mh5nOX4l/AlcShmqY=";
+    hash = "sha256-mgaESEbWZNcSIWFwDBCmRIDXx7zq0wkZJaeFs4yR7as=";
   };
 
   enableParallelBuilding = true;
