From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboostWithCuda: 3.0.5 -> 3.4.2
Date: Sat, 18 Oct 2025 03:39:59 +0000
Message-ID: <453110.patch.bf180789a60f@nixpkgs.nixlore.dev>
In-Reply-To: <453110@nixpkgs.nixlore.dev>
References: <453110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453110/commits/bf180789a60f765cbc952536d3c3743dc1bdbece
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 1e88515648bc..e091544947dc 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -46,7 +46,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + "xgboost";
-  version = "3.0.5";
+  version = "3.4.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     repo = "xgboost";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-khaD9gvKfUyWhkrIZXzGzKw/nfgeTcp9akCi5X3IORo=";
+    hash = "sha256-xdukBs4Y+JgQIKxXuY1Gh7gjYH+RbVpGrfjyljdytRk=";
   };
 
   nativeBuildInputs = [
