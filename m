From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.certipy-ad: relax beautifulsoup4
Date: Mon, 19 Jan 2026 20:32:56 +0000
Message-ID: <481748.patch.79d269a3f31d@nixpkgs.nixlore.dev>
In-Reply-To: <481748@nixpkgs.nixlore.dev>
References: <481748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481748/commits/79d269a3f31dcc36ad9f7ee83381dc3f6ba7900a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certipy-ad/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index ce11aba66c94..c31c15bbe9f7 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "argcomplete"
+    "beautifulsoup4"
     "cryptography"
     "dnspython"
     "ldap3"
@@ -40,8 +41,6 @@ buildPythonPackage rec {
     "pyopenssl"
   ];
 
-  pythonRemoveDeps = [ "bs4" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
