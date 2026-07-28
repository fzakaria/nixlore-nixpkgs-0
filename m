From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nwchem: 7.2.3 > 7.3.1
Date: Tue, 28 Jul 2026 08:45:37 +0000
Message-ID: <546593.patch.39733f7dc1e8@nixpkgs.nixlore.dev>
In-Reply-To: <546593@nixpkgs.nixlore.dev>
References: <546593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546593/commits/39733f7dc1e89e0ed8b2d9900675cea2a5401be4
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwchem/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nw/nwchem/package.nix b/pkgs/by-name/nw/nwchem/package.nix
index 63fe32ec7c7a..23101a232e6d 100644
--- a/pkgs/by-name/nw/nwchem/package.nix
+++ b/pkgs/by-name/nw/nwchem/package.nix
@@ -26,13 +26,13 @@ assert blas-ilp64.isILP64 == lapack-ilp64.isILP64;
 assert blas-ilp64.isILP64 == scalapack-ilp64.isILP64;
 
 let
-  versionGA = "5.8.2"; # Fixed by nwchem
+  versionGA = "5.9.2"; # Fixed by nwchem
 
   gaSrc = fetchFromGitHub {
     owner = "GlobalArrays";
     repo = "ga";
     rev = "v${versionGA}";
-    hash = "sha256-2ffQIg9topqKX7ygnWaa/UunL9d0Lj9qr9xucsjLuoY=";
+    hash = "sha256-leCvbWteOp7z7ORwtljA+KslHUptY2vdupZTmAjsArg=";
   };
 
   dftd3Src = fetchurl {
@@ -43,20 +43,20 @@ let
   plumedSrc = fetchFromGitHub {
     owner = "edoapra";
     repo = "plumed2";
-    rev = "88f06db71173e7893713a582e5ada7193e8ae1c9";
-    hash = "sha256-p5XNxHcE/QkJ5WdQH/xPp2EyrqCNjA/w/e1R2fkwYts=";
+    rev = "e7c908da50bde1c6399c9f0e445d6ea3330ddd9b";
+    hash = "sha256-CNlb6MTEkD977hj3xonYqZH1/WlQ1EdVD7cvL//heRM=";
   };
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwchem";
-  version = "7.2.3";
+  version = "7.3.1";
 
   src = fetchFromGitHub {
     owner = "nwchemgit";
     repo = "nwchem";
     tag = "v${finalAttrs.version}-release";
-    hash = "sha256-2qc4kLb/WmUJuJGonIyS7pgCfyt8yXdcpDAKU0RMY58=";
+    hash = "sha256-B/P7F5dV+Uy+im6t6FoO6DVAELKb7QwHyW2BFEYtYRE=";
   };
 
   strictDeps = true;
