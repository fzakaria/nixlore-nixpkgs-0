From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mlxtend: 0.24.0 -> 0.25.0
Date: Sun, 27 Sep 2026 20:02:50 +0000
Message-ID: <567618.patch.5a56970cf70c@nixpkgs.nixlore.dev>
In-Reply-To: <567618@nixpkgs.nixlore.dev>
References: <567618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567618/commits/5a56970cf70cd0e36fddb9fd44cf5af7f8e94997
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01ca4bbffa6df4a41eca3be9db4f78d7ff2357ed)
---
 pkgs/development/python-modules/mlxtend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 5c07d3d086bd..358d3598d20e 100644
--- a/pkgs/development/python-modules/mlxtend/default.nix
+++ b/pkgs/development/python-modules/mlxtend/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "mlxtend";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rasbt";
     repo = "mlxtend";
     tag = "v${version}";
-    hash = "sha256-zDMFfm8VqEfAQd11PZNp7HsoLcqrj3nMqnvKhXaeA04=";
+    hash = "sha256-h0qGvQfsWOCP/9XPlih94nGNp4ppplWJ+89qedYipPk=";
   };
 
   build-system = [ setuptools ];
