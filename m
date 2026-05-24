From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] texlive.withPackages: remove unused arguments
Date: Sun, 24 May 2026 16:33:12 +0000
Message-ID: <523671.patch.4bd0192e93ba@nixpkgs.nixlore.dev>
In-Reply-To: <523671@nixpkgs.nixlore.dev>
References: <523671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523671/commits/4bd0192e93ba9a74dd6f9c7ba2d3d3cac1dba9e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5804647d9e705b06e8347653120d19adbcdefc0)
---
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix   | 3 ---
 pkgs/tools/typesetting/tex/texlive/combine-wrapper.nix | 1 -
 2 files changed, 4 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 7d00099ece85..1e3c1948d6d2 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -1,7 +1,6 @@
 {
   # texlive package set
   tl,
-  bin,
 
   tlpdbVersion,
 
@@ -12,9 +11,7 @@
   makeWrapper,
   runCommand,
   writeShellScript,
-  writeText,
   toTLPkgSets,
-  bash,
   perl,
 
   # common runtime dependencies
diff --git a/pkgs/tools/typesetting/tex/texlive/combine-wrapper.nix b/pkgs/tools/typesetting/tex/texlive/combine-wrapper.nix
index 3176bebc368e..e7bd78ff720a 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine-wrapper.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine-wrapper.nix
@@ -2,7 +2,6 @@
 {
   lib,
   toTLPkgList,
-  toTLPkgSets,
   buildTeXEnv,
 }:
 args@{
