From: "Reynald Affeldt" <reynald.affeldt@aist.go.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.mathcomp-experimental-reals: update dependencies
Date: Mon, 08 Jun 2026 11:14:34 +0000
Message-ID: <529482.patch.f156a98a5cdb@nixpkgs.nixlore.dev>
In-Reply-To: <529482@nixpkgs.nixlore.dev>
References: <529482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529482/commits/f156a98a5cdbfa70a66a41388ca75043646757b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a61e3943437909831c6b081b2f2b75dea6a146f1)
---
 pkgs/development/rocq-modules/mathcomp-analysis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
index 192af0870312..1a77e673e4f7 100644
--- a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
@@ -38,8 +38,8 @@ let
   packages = {
     "classical" = [ ];
     "reals" = [ "classical" ];
-    "experimental-reals" = [ "reals" ];
     "analysis" = [ "reals" ];
+    "experimental-reals" = [ "analysis" ];
     "reals-stdlib" = [ "reals" ];
     "analysis-stdlib" = [
       "analysis"
