From: "Reynald Affeldt" <reynald.affeldt@aist.go.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.mathcomp-analysis: update dependencies
Date: Fri, 12 Jun 2026 08:06:36 +0000
Message-ID: <530972.patch.7a4666ffd8c8@nixpkgs.nixlore.dev>
In-Reply-To: <530972@nixpkgs.nixlore.dev>
References: <530972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530972/commits/7a4666ffd8c8ffa79f9fcd8dac6957f52f25debf
X-GitHub-Login: affeldt-aist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp-analysis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 0df390b8a9ee..b7a48541d7a6 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -84,7 +84,7 @@ let
     "classical" = [ ];
     "reals" = [ "classical" ];
     "experimental-reals" = [ "reals" ];
-    "analysis" = [ "reals" ];
+    "analysis" = [ "reals" "real-closed" ];
     "reals-stdlib" = [ "reals" ];
     "analysis-stdlib" = [
       "analysis"
