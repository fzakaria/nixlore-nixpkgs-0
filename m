From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.model-checker: remove disabled
Date: Sun, 09 Nov 2025 12:02:27 +0000
Message-ID: <460034.patch.bf3503cef77b@nixpkgs.nixlore.dev>
In-Reply-To: <460034@nixpkgs.nixlore.dev>
References: <460034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460034/commits/bf3503cef77b0246085a0c9919a8e7b0c3f647be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/model-checker/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/model-checker/default.nix b/pkgs/development/python-modules/model-checker/default.nix
index d5b978ee95eb..cc95fd51bb96 100644
--- a/pkgs/development/python-modules/model-checker/default.nix
+++ b/pkgs/development/python-modules/model-checker/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   networkx,
-  pythonOlder,
   setuptools,
   tqdm,
   z3-solver,
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "1.2.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "model_checker";
     inherit version;
