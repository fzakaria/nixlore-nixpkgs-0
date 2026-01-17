From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] red: mark rebol unfree
Date: Sat, 17 Jan 2026 07:10:51 +0000
Message-ID: <480931.patch.91228fb409e1@nixpkgs.nixlore.dev>
In-Reply-To: <480931@nixpkgs.nixlore.dev>
References: <480931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480931/commits/91228fb409e112dccb5f427dcf960ab5314cfec4
X-GitHub-Login: RuboGubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61054909e308df9f8a12f38ac2829c69bf89a805)
---
 pkgs/by-name/re/red/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/red/package.nix b/pkgs/by-name/re/red/package.nix
index 38b84f4f1699..67d193c25ad4 100644
--- a/pkgs/by-name/re/red/package.nix
+++ b/pkgs/by-name/re/red/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   rebol = fetchurl {
     url = "http://www.rebol.com/downloads/v278/rebol-core-278-4-2.tar.gz";
     sha256 = "1c1v0pyhf3d8z98qc93a5zmx0bbl0qq5lr8mbkdgygqsq2bv2xbz";
+    meta.license = lib.licenses.unfree; # https://www.rebol.com/license.html
   };
 
   buildInputs = [
