From: "Reynald Affeldt" <reynald.affeldt@aist.go.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.mathcomp-analysis: update dependencies
Date: Mon, 15 Jun 2026 08:47:59 +0000
Message-ID: <531927.patch.d517856ea1d6@nixpkgs.nixlore.dev>
In-Reply-To: <531927@nixpkgs.nixlore.dev>
References: <531927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531927/commits/d517856ea1d6c71fd2f5e35e1e3ae6dcb0eb993f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e376c4fbecc60bac12f89dbdfb8bca869bb6100)
---
 pkgs/development/coq-modules/mathcomp-analysis/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 0df390b8a9ee..3b366df94276 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -84,7 +84,10 @@ let
     "classical" = [ ];
     "reals" = [ "classical" ];
     "experimental-reals" = [ "reals" ];
-    "analysis" = [ "reals" ];
+    "analysis" = [
+      "reals"
+      "real-closed"
+    ];
     "reals-stdlib" = [ "reals" ];
     "analysis-stdlib" = [
       "analysis"
