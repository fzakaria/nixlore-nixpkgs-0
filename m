From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.allure-python-commons-test: 2.16.0 -> 2.16.2
Date: Sat, 24 Oct 2026 09:25:46 +0000
Message-ID: <578224.patch.24028b8fc620@nixpkgs.nixlore.dev>
In-Reply-To: <578224@nixpkgs.nixlore.dev>
References: <578224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578224/commits/24028b8fc620b0b24becbcc001fb94a51ae17e0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/allure-python-commons-test/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/allure-python-commons-test/default.nix b/pkgs/development/python-modules/allure-python-commons-test/default.nix
index b7b8395fde3b..f05f1cacd62f 100644
--- a/pkgs/development/python-modules/allure-python-commons-test/default.nix
+++ b/pkgs/development/python-modules/allure-python-commons-test/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "allure-python-commons-test";
-  version = "2.16.0";
+  version = "2.16.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "allure_python_commons_test";
     inherit version;
-    hash = "sha256-otfGxWNnbMUGuQcqsroOOfiqhCQqe25c39Ur57ek2og=";
+    hash = "sha256-2W2kmIWF6vgPRKKDwK+/jhnQk8LZoe710U0iqmQnKaE=";
   };
 
   postPatch = ''
