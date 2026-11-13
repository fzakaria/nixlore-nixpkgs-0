From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alibuild: 1.17.48 -> 2.0.7
Date: Fri, 13 Nov 2026 15:34:32 +0000
Message-ID: <587728.patch.31cc8f64f5a1@nixpkgs.nixlore.dev>
In-Reply-To: <587728@nixpkgs.nixlore.dev>
References: <587728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587728/commits/31cc8f64f5a177a7ce91c854ded4b7db959e3223
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alibuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alibuild/package.nix b/pkgs/by-name/al/alibuild/package.nix
index 75a73ca3875d..6a9e46f86493 100644
--- a/pkgs/by-name/al/alibuild/package.nix
+++ b/pkgs/by-name/al/alibuild/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "alibuild";
-  version = "1.17.48";
+  version = "2.0.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uxATZVPvdk5TICoSc2yRwRxBNRRd5UC888YWyHv/4tA=";
+    hash = "sha256-wkzPwHC0YQ/pEB8zbZFSsUYclg5+7RxsTDlNCnfFGKI=";
   };
 
   build-system = with python3Packages; [
