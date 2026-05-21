From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glymur: 0.14.7 -> 0.14.8
Date: Thu, 21 May 2026 18:15:50 +0000
Message-ID: <522748.patch.053b805ff1cb@nixpkgs.nixlore.dev>
In-Reply-To: <522748@nixpkgs.nixlore.dev>
References: <522748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522748/commits/053b805ff1cb6c43e65461ee50db196ad27dfe1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glymur/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index b2a88ceb8ea3..838513a4b786 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "glymur";
-  version = "0.14.7";
+  version = "0.14.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quintusdias";
     repo = "glymur";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tcc37By5xukcN/C+RxA+B8fmFRlGQDl0aSkkT3zE9ws=";
+    hash = "sha256-EBmRFylJgYPmjhc4uQDzSgnEZk6C3GRXcsxnim7JFko=";
   };
 
   patches = [
