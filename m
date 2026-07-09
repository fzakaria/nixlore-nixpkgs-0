From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] rPackages.XVector: fix dependencies
Date: Thu, 09 Jul 2026 14:49:42 +0000
Message-ID: <540016.patch.07c12b0e1f57@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/07c12b0e1f57c9e8c52b4aaa85a209b796ceb139
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index b4853dab9564..91f81bba1a20 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1011,7 +1011,6 @@ let
     gmapR = [ pkgs.zlib.dev ];
     Rsubread = [ pkgs.zlib.dev ];
     Rsubbotools = [ pkgs.gsl ];
-    XVector = [ pkgs.zlib.dev ];
     Rsamtools = with pkgs; [
       zlib.dev
       curl.dev
@@ -1656,6 +1655,7 @@ let
       pkgs.lapack
       pkgs.blas
     ];
+    XVector = [ pkgs.zlib ];
   };
 
   packagesRequiringX = [
