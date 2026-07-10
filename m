From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] rPackages.RODBC: fix dependencies
Date: Fri, 10 Jul 2026 20:13:33 +0000
Message-ID: <540492.patch.03068f7ecd55@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/03068f7ecd554cb30039f204d0e0e3add55a5e8c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dd76bc35e626..6808746da481 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -442,7 +442,6 @@ let
     RJMCMCNucleosomes = [ pkgs.gsl ]; # for gsl-config
     RMySQL = [ pkgs.libmysqlclient ]; # for mysql_config
     RNetCDF = [ pkgs.pkg-config ];
-    RODBC = [ pkgs.libiodbc ];
     RPesto = with pkgs; [
       cargo
       rustc
@@ -1112,6 +1111,7 @@ let
     ];
     RNifti = [ pkgs.zlib ];
     RNiftyReg = [ pkgs.zlib ];
+    RODBC = [ pkgs.libiodbc ];
     RPostgres = with pkgs; [ libpq ];
     RProtoBuf = with pkgs; [
       protobuf
