From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/93] checkra1n: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:43 +0000
Message-ID: <516961.patch.e7ec85619003@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/e7ec85619003158323de5fb63a5fb5b4ebc27aa0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkra1n/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkra1n/package.nix b/pkgs/by-name/ch/checkra1n/package.nix
index b65c5da47d26..106995e7471d 100644
--- a/pkgs/by-name/ch/checkra1n/package.nix
+++ b/pkgs/by-name/ch/checkra1n/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "checkra1n";
   version = "0.12.4";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -dm755 "$out/bin"
-    install -m755 $src $out/bin/${pname}
+    install -m755 $src $out/bin/checkra1n
   '';
 
   meta = {
