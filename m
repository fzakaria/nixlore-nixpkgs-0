From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.allure-python-commons: 2.16.0 -> 2.16.2
Date: Thu, 05 Nov 2026 19:01:39 +0000
Message-ID: <583744.patch.0221865362db@nixpkgs.nixlore.dev>
In-Reply-To: <583744@nixpkgs.nixlore.dev>
References: <583744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583744/commits/0221865362db7473b61f3a377b1d9ca61ee2c99b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/allure-python-commons/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/allure-python-commons/default.nix b/pkgs/development/python-modules/allure-python-commons/default.nix
index ea8a86b9d15a..fcf2b3bd6090 100644
--- a/pkgs/development/python-modules/allure-python-commons/default.nix
+++ b/pkgs/development/python-modules/allure-python-commons/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "allure-python-commons";
-  version = "2.16.0";
+  version = "2.16.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "allure_python_commons";
     inherit version;
-    hash = "sha256-7NySuv6gdLq5a18sTrMQCCU0AYj1rs5giugOztcJs28=";
+    hash = "sha256-LfhxMa5cvZQeZWpWJhAAGJhi68tx5MRDWHnuKnwH2qE=";
   };
 
   postPatch = ''
