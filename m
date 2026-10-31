From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-recording: 0.13.4 -> 0.14.0
Date: Sat, 31 Oct 2026 17:27:12 +0000
Message-ID: <581474.patch.4598bc372555@nixpkgs.nixlore.dev>
In-Reply-To: <581474@nixpkgs.nixlore.dev>
References: <581474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581474/commits/4598bc372555408d6397faff8ab6f0af7b35bd6e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kiwicom/pytest-recording/compare/v0.13.4...v0.14.0

Changelog: https://github.com/kiwicom/pytest-recording/blob/v0.14.0/docs/changelog.rst
---
 pkgs/development/python-modules/pytest-recording/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
index 4632f7de9365..114485ec6c4f 100644
--- a/pkgs/development/python-modules/pytest-recording/default.nix
+++ b/pkgs/development/python-modules/pytest-recording/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-recording";
-  version = "0.13.4";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kiwicom";
     repo = "pytest-recording";
     tag = "v${version}";
-    hash = "sha256-S++MnI0GgpQxS6kFkt05kcE4JMW7jyFjJ3o7DhfYoVA=";
+    hash = "sha256-C2eiuOIxXjwcxk57JepFItym9OqZtwpTOog4CiX7PnE=";
   };
 
   build-system = [ hatchling ];
@@ -56,6 +56,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pytest_recording" ];
 
   meta = {
+    changelog = "https://github.com/kiwicom/pytest-recording/blob/${src.tag}/docs/changelog.rst";
     description = "Pytest plugin that allows you recording of network interactions via VCR.py";
     homepage = "https://github.com/kiwicom/pytest-recording";
     license = lib.licenses.mit;
