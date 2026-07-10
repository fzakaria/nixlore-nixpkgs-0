From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] rPackages.DEploid{,_utils}: fix dependencies
Date: Fri, 10 Jul 2026 20:13:06 +0000
Message-ID: <540492.patch.cb4882385bb7@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/cb4882385bb784e0ae0eedde9e9cfa84a1cff615
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index df3018be2ff5..86eee7a18fca 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -423,8 +423,6 @@ let
     Cardinal = [ pkgs.which ];
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
-    DEploid = [ pkgs.zlib.dev ];
-    DEploid_utils = [ pkgs.zlib.dev ];
     DiffBind = with pkgs; [
       zlib.dev
       xz.dev
@@ -1073,6 +1071,8 @@ let
       openbabel
       zlib.dev
     ];
+    DEploid = [ pkgs.zlib ];
+    DEploid_utils = [ pkgs.zlib ];
     DGP4LCF = [
       pkgs.lapack
       pkgs.blas
