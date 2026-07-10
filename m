From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] rPackages.Rhtslib: fix dependencies
Date: Fri, 10 Jul 2026 20:12:56 +0000
Message-ID: <540492.patch.34bb5c2c09fd@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/34bb5c2c09fd0e16cecf215e07a6e66035468344
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 10e24afa680a..8c372457454d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -519,14 +519,6 @@ let
       mpi
       pcre.dev
     ];
-    Rhtslib = with pkgs; [
-      zlib.dev
-      automake
-      autoconf
-      bzip2.dev
-      xz.dev
-      curl.dev
-    ];
     Rigraphlib = [ pkgs.cmake ];
     Rlibeemd = [ pkgs.gsl ];
     Rmpfr = with pkgs; [
@@ -1184,6 +1176,12 @@ let
       curl
       zlib.dev
     ];
+    Rhtslib = with pkgs; [
+      bzip2
+      curl
+      xz
+      zlib
+    ];
     RmecabKo = [ pkgs.mecab ];
     Rmmquant = [ pkgs.zlib.dev ];
     RoBMA = [ pkgs.jags ];
