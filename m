From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivictpp: 1.3.2 -> 1.3.3-pre2
Date: Sun, 15 Feb 2026 08:40:41 +0000
Message-ID: <490600.patch.89e9f6e18152@nixpkgs.nixlore.dev>
In-Reply-To: <490600@nixpkgs.nixlore.dev>
References: <490600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490600/commits/89e9f6e18152ac1eebabf048f67418b30d641cd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivictpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivictpp/package.nix b/pkgs/by-name/vi/vivictpp/package.nix
index 8a77dc8faf11..367e916781f4 100644
--- a/pkgs/by-name/vi/vivictpp/package.nix
+++ b/pkgs/by-name/vi/vivictpp/package.nix
@@ -21,7 +21,7 @@
 }:
 
 let
-  version = "1.3.2";
+  version = "1.3.3-pre2";
   withSubprojects = stdenv.mkDerivation {
     pname = "sources-with-subprojects";
     inherit version;
@@ -31,7 +31,7 @@ let
       repo = "vivictpp";
       tag = "v${version}";
       fetchSubmodules = true;
-      hash = "sha256-s93tqsXiU7NESI594tmHE/2ymaE68lcaGSOM2GDHPLU=";
+      hash = "sha256-wVTTpJwDwglqODjW4RygMa+ZiVUJxoorkHMhiBHvDBw=";
     };
 
     nativeBuildInputs = [
@@ -49,7 +49,7 @@ let
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-RQRlH+wByWRfVyVR/kjjUm9/fLXUupd2yRK80FogzRM=";
+    outputHash = "sha256-irWdDsZ8K1dg4Y4L3KIqmdi+kYTEjtaelcjN5oVi3aA=";
   };
 in
 stdenv.mkDerivation {
