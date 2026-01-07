From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pydeps: remove disabled
Date: Wed, 07 Jan 2026 01:09:11 +0000
Message-ID: <477605.patch.e8ea818007ed@nixpkgs.nixlore.dev>
In-Reply-To: <477605@nixpkgs.nixlore.dev>
References: <477605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477605/commits/e8ea818007ed0566bdb71e9060446ce90d57e055
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeps/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydeps/default.nix b/pkgs/development/python-modules/pydeps/default.nix
index 88f9203337fc..41e4feb27eba 100644
--- a/pkgs/development/python-modules/pydeps/default.nix
+++ b/pkgs/development/python-modules/pydeps/default.nix
@@ -5,7 +5,6 @@
   graphviz,
   stdlib-list,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   setuptools,
   toml,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "3.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "thebjorn";
     repo = "pydeps";
