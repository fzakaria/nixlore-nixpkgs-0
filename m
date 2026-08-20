From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: 2.8.5 -> 2.8.6
Date: Thu, 20 Aug 2026 00:34:49 +0000
Message-ID: <554538.patch.d20aefe61cc6@nixpkgs.nixlore.dev>
In-Reply-To: <554538@nixpkgs.nixlore.dev>
References: <554538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554538/commits/d20aefe61cc65710e284e3cdb94cb1790b0f85af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dar/package.nix b/pkgs/by-name/da/dar/package.nix
index 834db2cd29fd..c01e349264c6 100644
--- a/pkgs/by-name/da/dar/package.nix
+++ b/pkgs/by-name/da/dar/package.nix
@@ -21,12 +21,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.8.5";
+  version = "2.8.6";
   pname = "dar";
 
   src = fetchzip {
     url = "mirror://sourceforge/dar/dar-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-VPBj5/e67DutuZOBBDkCbM9Hke7gZW8FpvgQH5hcXJ0=";
+    sha256 = "sha256-wO2W/iZwbaytduQE8DOGtgLXd92nm8CGafZaoygwRJY=";
   };
 
   outputs = [
