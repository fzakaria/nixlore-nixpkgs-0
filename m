From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] engauge-digitizer: remove unused libpng12 dependency
Date: Fri, 23 Oct 2026 15:32:34 +0000
Message-ID: <577920.patch.a4898a4b539b@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/a4898a4b539b40cabbbe6b4b49d401b5740444a3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- built on `x86_64-linux`
- verified output is bit-identical (excluding the package store path) using
  `diffoscope`, which by definition means this does not change behavior.
---
 pkgs/by-name/en/engauge-digitizer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/en/engauge-digitizer/package.nix b/pkgs/by-name/en/engauge-digitizer/package.nix
index b8f331deae1d..3187e2b009c3 100644
--- a/pkgs/by-name/en/engauge-digitizer/package.nix
+++ b/pkgs/by-name/en/engauge-digitizer/package.nix
@@ -6,7 +6,6 @@
   libjpeg,
   log4cpp,
   openjpeg,
-  libpng12,
   libsForQt5,
   qt5,
 }:
@@ -31,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qtbase
     qt5.qttools
     libsForQt5.poppler
-    libpng12
     openjpeg
     openjpeg.dev
     log4cpp
