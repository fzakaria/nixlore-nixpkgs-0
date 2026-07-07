From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] rPackages.fraq: add missing deps
Date: Tue, 07 Jul 2026 15:56:32 +0000
Message-ID: <539315.patch.2867d59a3e02@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/2867d59a3e023cd57b6c40b0da15a25d2dbef6d7
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 123f4824e99e..3c6c1ce9d34e 100644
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
