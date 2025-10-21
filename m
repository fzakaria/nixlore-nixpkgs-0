From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.chipwhisperer: minor cleanup
Date: Tue, 21 Oct 2025 02:32:28 +0000
Message-ID: <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
In-Reply-To: <454070@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070/commits/70285b8aaa8d307d835beb7ba12f91fa22949118
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chipwhisperer/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
index 1cc7fc8657bb..dcc446611b45 100644
--- a/pkgs/development/python-modules/chipwhisperer/default.nix
+++ b/pkgs/development/python-modules/chipwhisperer/default.nix
@@ -43,8 +43,6 @@ buildPythonPackage rec {
     hash = "sha256-C7QP044QEP7vmz1lMseLtMTYoKn5SoFV/q9URY7yQ6I=";
   };
 
-  # Build
-
   pyproject = true;
 
   build-system = [
@@ -70,8 +68,6 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  # Install
-
   nativeInstallCheckInputs = [
     udevCheckHook
   ];
@@ -90,8 +86,6 @@ buildPythonPackage rec {
     EOF
   '';
 
-  # Check
-
   pythonImportsCheck = [ "chipwhisperer" ];
 
   nativeCheckInputs = [
