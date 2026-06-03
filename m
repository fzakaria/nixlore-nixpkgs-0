From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsampler: 1.0.1 -> 1.0.2
Date: Wed, 03 Jun 2026 00:36:21 +0000
Message-ID: <527351.patch.0dc3912639a7@nixpkgs.nixlore.dev>
In-Reply-To: <527351@nixpkgs.nixlore.dev>
References: <527351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527351/commits/0dc3912639a7b908f08a6b94343bae275d3a04ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qs/qsampler/package.nix b/pkgs/by-name/qs/qsampler/package.nix
index 9b248ba193f2..00e2b1bea1e7 100644
--- a/pkgs/by-name/qs/qsampler/package.nix
+++ b/pkgs/by-name/qs/qsampler/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qsampler";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/qsampler/qsampler-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cvdnVE3FmsgLy5s6N2nX+2fM4Nyri+rUaxQQeWGluxo=";
+    hash = "sha256-z+rSHQD/HpEdpGpYqNoMXRUPnmmav5qORcLel43Ahk8=";
   };
 
   nativeBuildInputs = [
