From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitfetch: 1.3.2 -> 1.3.3
Date: Mon, 23 Mar 2026 00:46:57 +0000
Message-ID: <502359.patch.a6c033aed872@nixpkgs.nixlore.dev>
In-Reply-To: <502359@nixpkgs.nixlore.dev>
References: <502359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502359/commits/a6c033aed8729b0c2074a0544bdd515edd1b0bba
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfetch/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
index 53e2570661c5..3e718dac5cc5 100644
--- a/pkgs/by-name/gi/gitfetch/package.nix
+++ b/pkgs/by-name/gi/gitfetch/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitfetch";
-  version = "1.3.2";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matars";
     repo = "gitfetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HAZUdGCITr4in0K/LOSZaMHZpPjrHxcg7kAF1J0vl1I=";
+    hash = "sha256-dVJdc0iqcl/+s3v+ui6XtKRlOuYoFVYWlG0GtTZLr5o=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -23,6 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     requests
     readchar
+    webcolors
   ];
 
   makeWrapperArgs = [
