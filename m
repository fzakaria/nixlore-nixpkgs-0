From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] rPackages.Rglpk: fix dependencies
Date: Fri, 10 Jul 2026 20:13:44 +0000
Message-ID: <540492.patch.7f46b0063437@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/7f46b00634372866e40c7c093456424448f4c909
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dc620841d1fa..0b69a162cd6a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -462,7 +462,6 @@ let
       pkg-config
     ];
     RcppZiggurat = [ pkgs.gsl ]; # for gsl-config
-    Rglpk = [ pkgs.glpk ];
     Rhdf5lib = with pkgs; [
       cmake
     ];
@@ -1139,6 +1138,7 @@ let
       bzip2.dev
       zlib.dev
     ];
+    Rglpk = [ pkgs.glpk ];
     Rhdf5lib = with pkgs; [
       curl
       zlib.dev
