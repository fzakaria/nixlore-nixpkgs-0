From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.cle: 10.0.4 -> 10.0.5
Date: Tue, 03 Nov 2026 19:01:59 +0000
Message-ID: <582795.patch.c87b9c277c5e@nixpkgs.nixlore.dev>
In-Reply-To: <582795@nixpkgs.nixlore.dev>
References: <582795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582795/commits/c87b9c277c5e08f32e73f92654e19203f11d7d5c
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the matching binaries fixtures.

https://github.com/angr/cle/compare/v10.0.4...v10.0.5

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/python-modules/cle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index d82c0b8811c3..5a3a9cde598f 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   pname = "cle";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.4";
+  version = "10.0.5";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "cle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SjPIjxB7JdWn734FaeRw3ytv8Qc86DD0t7wuWiUxnQ8=";
+    hash = "sha256-sOwZfl77pPqP4Gp07r9Ydw9KO1Mk5T+7jmjMQBiZs34=";
   };
 
   pythonRelaxDeps = [ "arpy" ];
@@ -70,7 +70,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "binaries";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EfmNEokXDCbiBpxQLhM1XG2hI/+n+QIFS3eNlEMdbe4=";
+    hash = "sha256-yB9R2MvnUCgLY61ejvf+qRj65YDDkVSifxvtqRJbYOk=";
   };
 
   disabledTests = [
