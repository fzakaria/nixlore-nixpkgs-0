From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.khanaa: use unittestStartDir
Date: Fri, 29 May 2026 05:29:10 +0000
Message-ID: <525430.patch.fb24f956ab70@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/fb24f956ab7079449c8c9b78ae6c98769bcc0ced
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/khanaa/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/khanaa/default.nix b/pkgs/development/python-modules/khanaa/default.nix
index aa3f7d2871ea..207af75f2143 100644
--- a/pkgs/development/python-modules/khanaa/default.nix
+++ b/pkgs/development/python-modules/khanaa/default.nix
@@ -28,9 +28,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlags = [
-    "--start-directory=tests"
-  ];
+  unittestStartDir = "tests";
 
   pythonImportsCheck = [ "khanaa" ];
 
