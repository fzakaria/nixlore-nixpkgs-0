From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboost: 3.0.4 -> 3.0.5
Date: Fri, 05 Sep 2025 13:26:53 +0000
Message-ID: <440420.patch.12525e0f220d@nixpkgs.nixlore.dev>
In-Reply-To: <440420@nixpkgs.nixlore.dev>
References: <440420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440420/commits/12525e0f220db625d6874784ddcbd1f38c35894a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 6c30816fdda5..6601291b69a4 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -48,14 +48,14 @@ effectiveStdenv.mkDerivation rec {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + pnameBase;
-  version = "3.0.4";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "dmlc";
     repo = pnameBase;
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-4p+Qhsf6G6yWmJo1O4EOPdBmWTtLc2Q9SmyxUZYJzLo=";
+    hash = "sha256-khaD9gvKfUyWhkrIZXzGzKw/nfgeTcp9akCi5X3IORo=";
   };
 
   nativeBuildInputs = [
