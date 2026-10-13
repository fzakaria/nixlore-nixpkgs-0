From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gifsicle: 1.96 -> 1.98
Date: Tue, 13 Oct 2026 01:08:42 +0000
Message-ID: <573432.patch.96b363248488@nixpkgs.nixlore.dev>
In-Reply-To: <573432@nixpkgs.nixlore.dev>
References: <573432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573432/commits/96b3632484880b387045c5f6387e6196f281047c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gifsicle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gifsicle/package.nix b/pkgs/by-name/gi/gifsicle/package.nix
index 2c9c51181013..afd41deec654 100644
--- a/pkgs/by-name/gi/gifsicle/package.nix
+++ b/pkgs/by-name/gi/gifsicle/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gifsicle";
-  version = "1.96";
+  version = "1.98";
 
   src = fetchurl {
     url = "https://www.lcdf.org/gifsicle/gifsicle-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/SPSeWgabf48FSZOM/NEBFs7pHPaTRn0nmelCZSwd/s=";
+    hash = "sha256-6dTMCBbblcZNMuefd4g22w8ffrFYaEkL0zAQTlFGtm4=";
   };
 
   buildInputs = lib.optionals gifview [
