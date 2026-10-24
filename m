From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.902 -> 2.25.903
Date: Sat, 24 Oct 2026 23:25:00 +0000
Message-ID: <578562.patch.a1731ab59e80@nixpkgs.nixlore.dev>
In-Reply-To: <578562@nixpkgs.nixlore.dev>
References: <578562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578562/commits/a1731ab59e801227ec6ef3a726c37d631b3b7ae6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.902...2.25.903

Changelog: https://github.com/jawah/urllib3.future/blob/2.25.903/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 9ba6cc0702ac..ebb3d969abf9 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.902";
+  version = "2.25.903";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-YzGZJc4uy8eKHX3vrAUStwvSb1TN7W1880DHrtzhoc4=";
+    hash = "sha256-5GOXvGHDNJWbb5OwTtzRDogYlZmlD1XIEd5OTGHvMdw=";
   };
 
   postPatch = ''
