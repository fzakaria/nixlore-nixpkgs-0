From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 7.0.1 -> 7.1.1
Date: Wed, 18 Nov 2026 22:44:45 +0000
Message-ID: <590134.patch.dcf226f4539a@nixpkgs.nixlore.dev>
In-Reply-To: <590134@nixpkgs.nixlore.dev>
References: <590134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590134/commits/dcf226f4539a9f743ea38ac49fed4cc96ade7b9b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/7.0.1...7.1.1

Changelog: https://github.com/py-pdf/pypdf/blob/7.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 84c307b9e90d..b6ac78dedbce 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "7.0.1";
+  version = "7.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-US6xKukjLUN1Z5BwF8ZewN3USC/L6MJ6jrira70VwGI=";
+    hash = "sha256-if4DKN0yKEfZuH+chz12AiMgrpzsqGMG9EgzUUBViY0=";
   };
 
   outputs = [
