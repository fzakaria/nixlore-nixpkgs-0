From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] red: mark rebol unfree
Date: Wed, 10 Dec 2025 19:42:21 +0000
Message-ID: <469688.patch.2c3f772c577e@nixpkgs.nixlore.dev>
In-Reply-To: <469688@nixpkgs.nixlore.dev>
References: <469688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469688/commits/2c3f772c577ee367c44e49ab8a0a60f5bccb2fba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61054909e308df9f8a12f38ac2829c69bf89a805)
---
 pkgs/by-name/re/red/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/red/package.nix b/pkgs/by-name/re/red/package.nix
index 43b7340b0ce8..8cc7cdc9b4e7 100644
--- a/pkgs/by-name/re/red/package.nix
+++ b/pkgs/by-name/re/red/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   rebol = fetchurl {
     url = "http://www.rebol.com/downloads/v278/rebol-core-278-4-2.tar.gz";
     sha256 = "1c1v0pyhf3d8z98qc93a5zmx0bbl0qq5lr8mbkdgygqsq2bv2xbz";
+    meta.license = lib.licenses.unfree; # https://www.rebol.com/license.html
   };
 
   buildInputs = [
