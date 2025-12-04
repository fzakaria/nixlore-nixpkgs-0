From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.reconplogger: remove disabled
Date: Thu, 04 Dec 2025 20:56:22 +0000
Message-ID: <467925.patch.79a2bb97359d@nixpkgs.nixlore.dev>
In-Reply-To: <467925@nixpkgs.nixlore.dev>
References: <467925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467925/commits/79a2bb97359d2a8bbc4c97f57acbb55d2b1a1da8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reconplogger/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/reconplogger/default.nix b/pkgs/development/python-modules/reconplogger/default.nix
index 1f42bfcf8b91..3aa5f56cbf25 100644
--- a/pkgs/development/python-modules/reconplogger/default.nix
+++ b/pkgs/development/python-modules/reconplogger/default.nix
@@ -5,7 +5,6 @@
   flask,
   logmatic-python,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   requests,
   setuptools,
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "4.18.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "omni-us";
     repo = "reconplogger";
