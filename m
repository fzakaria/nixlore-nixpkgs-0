From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fslpy: 3.21.1 -> 3.23.0
Date: Mon, 25 Aug 2025 17:45:23 +0000
Message-ID: <436827.patch.f177c2cbc7c9@nixpkgs.nixlore.dev>
In-Reply-To: <436827@nixpkgs.nixlore.dev>
References: <436827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436827/commits/f177c2cbc7c99c6981e4ac1502c9a60b78b97d73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fslpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fslpy/default.nix b/pkgs/development/python-modules/fslpy/default.nix
index 48d828abea24..3edbf75a21de 100644
--- a/pkgs/development/python-modules/fslpy/default.nix
+++ b/pkgs/development/python-modules/fslpy/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "fslpy";
-  version = "3.21.1";
+  version = "3.23.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "fsl";
     repo = "fslpy";
     rev = "refs/tags/${version}";
-    hash = "sha256-O0bhzu6zZeuGJqXAwlgM8qHkgtaGCmg7xSkOqbZH2eA=";
+    hash = "sha256-lY/7TNOqGK0pRm5Rne1nrqXVQDZPkHwlZV9ITsOwp9Q=";
   };
 
   build-system = [ setuptools ];
