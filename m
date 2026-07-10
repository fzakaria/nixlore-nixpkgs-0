From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] rPackages.RcppCNPy: fix dependencies
Date: Fri, 10 Jul 2026 20:13:39 +0000
Message-ID: <540492.patch.29b9bec3eab0@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/29b9bec3eab06b976d058abfab5efdaf3ee9f815
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 24f32b767640..5a032549b580 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -449,7 +449,6 @@ let
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
     RationalMatrix = [ pkgs.pkg-config ];
-    RcppCNPy = [ pkgs.zlib.dev ];
     RcppCWB = [
       pkgs.pkg-config
       pkgs.pcre2
@@ -1124,6 +1123,7 @@ let
     Rbwa = [ pkgs.zlib ];
     RcppAlgos = [ pkgs.gmp.dev ];
     RcppBigIntAlgos = [ pkgs.gmp.dev ];
+    RcppCNPy = [ pkgs.zlib ];
     RcppCWB = with pkgs; [
       pcre.dev
       glib.dev
