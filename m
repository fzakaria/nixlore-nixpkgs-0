From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dialog: 1.3-20260107 -> 1.3-20260721
Date: Wed, 25 Nov 2026 15:02:23 +0000
Message-ID: <593124.patch.1a441faac573@nixpkgs.nixlore.dev>
In-Reply-To: <593124@nixpkgs.nixlore.dev>
References: <593124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593124/commits/1a441faac5736f8dd23ab8caa3e100fae88a4900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dialog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dialog/package.nix b/pkgs/by-name/di/dialog/package.nix
index c7568e76d06d..a93ca046be0b 100644
--- a/pkgs/by-name/di/dialog/package.nix
+++ b/pkgs/by-name/di/dialog/package.nix
@@ -12,11 +12,11 @@
 assert unicodeSupport -> ncurses.unicodeSupport;
 stdenv.mkDerivation (finalAttrs: {
   pname = "dialog";
-  version = "1.3-20260107";
+  version = "1.3-20260721";
 
   src = fetchurl {
     url = "https://invisible-island.net/archives/dialog/dialog-${finalAttrs.version}.tgz";
-    hash = "sha256-eLPdGNleUPC+j5ucHnz/4oyb8c3yDVs+8XJ5xNo1xbU=";
+    hash = "sha256-Yr31kFfU92ChzCIXgn8HiHtKPuv2lMJerNSAPSFxzcY=";
   };
 
   nativeBuildInputs = lib.optionals withLibrary [
