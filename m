From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-section-index: 0.3.10 -> 0.3.12
Date: Tue, 10 Nov 2026 15:42:38 +0000
Message-ID: <586193.patch.825e611f64f0@nixpkgs.nixlore.dev>
In-Reply-To: <586193@nixpkgs.nixlore.dev>
References: <586193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586193/commits/825e611f64f0ee47731e3554a0d5fab984b8341a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-section-index/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-section-index/default.nix b/pkgs/development/python-modules/mkdocs-section-index/default.nix
index c077554302c2..a46006bdc4f5 100644
--- a/pkgs/development/python-modules/mkdocs-section-index/default.nix
+++ b/pkgs/development/python-modules/mkdocs-section-index/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatchling,
   mkdocs,
+  properdocs,
   pytestCheckHook,
   mechanicalsoup,
   testfixtures,
@@ -13,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-section-index";
-  version = "0.3.10";
+  version = "0.3.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oprypin";
     repo = "mkdocs-section-index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cw/a17xliK68vStC20f+IHI3nQl1/s/lIIj1tyQJti0=";
+    hash = "sha256-gQ3hOEwds8isv96J3dp9iTPJ737z0z8R7Cgxa71tjXw=";
   };
 
   build-system = [
@@ -29,6 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     mkdocs
+    properdocs
   ];
 
   pythonImportsCheck = [
