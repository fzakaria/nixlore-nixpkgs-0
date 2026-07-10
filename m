From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] rPackages.RVowpalWabbit: fix dependencies
Date: Fri, 10 Jul 2026 20:13:35 +0000
Message-ID: <540492.patch.155cda9918a0@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/155cda9918a0cd4c1d835806a8c27ce522d4d3a8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4e0757917c40..0fafd11aee7d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -448,10 +448,6 @@ let
     ];
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
-    RVowpalWabbit = with pkgs; [
-      zlib.dev
-      boost
-    ];
     RationalMatrix = [
       pkgs.pkg-config
       pkgs.gmp.dev
@@ -1122,6 +1118,10 @@ let
       boost.dev
     ];
     RSclient = [ pkgs.openssl ];
+    RVowpalWabbit = with pkgs; [
+      boost
+      zlib
+    ];
     Rarr = [ pkgs.zlib.dev ];
     Rbowtie = with pkgs; [ zlib.dev ];
     Rbowtie2 = [ pkgs.zlib.dev ];
