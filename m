From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.fraq: add missing deps
Date: Fri, 17 Jul 2026 01:39:42 +0000
Message-ID: <542774.patch.5cfa10e0faed@nixpkgs.nixlore.dev>
In-Reply-To: <542774@nixpkgs.nixlore.dev>
References: <542774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542774/commits/5cfa10e0faed9f7dada657b6e99da4f0c82075dc
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index b3b110538922..098ab6a0ac9a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -643,6 +643,7 @@ let
     flint = [ pkgs.pkg-config ];
     flowPeaks = [ pkgs.gsl ]; # for gsl-config
     frailtyMMpen = [ pkgs.gsl ]; # for gsl-config
+    fraq = [ pkgs.pkg-config ];
     fru = with pkgs; [
       cargo
       rustc
@@ -1244,6 +1245,10 @@ let
     ];
     flowWorkspace = [ pkgs.zlib.dev ];
     frailtyMMpen = [ pkgs.gsl ];
+    fraq = with pkgs; [
+      zlib
+      zstd
+    ];
     fs = [ pkgs.libuv ];
     gamstransfer = [ pkgs.zlib ];
     gaston = with pkgs; [ zlib.dev ];
