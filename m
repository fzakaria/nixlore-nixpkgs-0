From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaphor: 3.3.2 -> 3.4.0
Date: Fri, 27 Nov 2026 08:56:03 +0000
Message-ID: <594023.patch.ce3e0ed92af1@nixpkgs.nixlore.dev>
In-Reply-To: <594023@nixpkgs.nixlore.dev>
References: <594023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594023/commits/ce3e0ed92af14ddf082f7e0f60a185dd0598d91a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gaphor/gaphor/compare/3.3.2...3.4.0

Changelog: https://github.com/gaphor/gaphor/releases/tag/3.4.0
---
 pkgs/by-name/ga/gaphor/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
index fd0cd063667b..9ca86f952163 100644
--- a/pkgs/by-name/ga/gaphor/package.nix
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gaphor";
-  version = "3.3.2";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gaphor";
     repo = "gaphor";
     tag = finalAttrs.version;
-    hash = "sha256-oSPdWQcdt00SSdvlnAtPrsACBCiA4NlCE9Fwt4G9bjk=";
+    hash = "sha256-JQaDZjVyBf36YGlbk3JLPMzvlm5/pPltTt+V7eH+MWQ=";
   };
 
   pythonRelaxDeps = [
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "pygobject"
     "dulwich"
     "jedi"
+    "pycairo"
   ];
 
   nativeBuildInputs = [
