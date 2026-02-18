From: "Emily Albini" <emily@oxidecomputer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litecli: 1.12.3 -> 1.17.1
Date: Wed, 18 Feb 2026 20:31:48 +0000
Message-ID: <491860.patch.67b59df601bc@nixpkgs.nixlore.dev>
In-Reply-To: <491860@nixpkgs.nixlore.dev>
References: <491860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491860/commits/67b59df601bcbc2439d0ac68f0146b367121ab7d
X-GitHub-Login: emilyalbini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litecli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
index ef60038997db..9b02d2607f2e 100644
--- a/pkgs/by-name/li/litecli/package.nix
+++ b/pkgs/by-name/li/litecli/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "litecli";
-  version = "1.12.3";
+  version = "1.17.1";
 
   pyproject = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "dbcli";
     repo = "litecli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TPwzXfb4n6wTe6raQ5IowKdhGkKrf2pmSS2+Q03NKYk=";
+    hash = "sha256-YSPNtDL5rNgRh5lJBKfL1jjWemlmf3eesBMSLyJVRLY=";
   };
 
   dependencies =
@@ -31,6 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [
     setuptools
+    setuptools-scm
   ];
 
   nativeCheckInputs = with python3Packages; [
