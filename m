From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] python3Packages.sopel: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:52 +0000
Message-ID: <479981.patch.020c79594b25@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/020c79594b25bf2e6b179faba1e8ab0b379f672e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sopel/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
index f54e7bf9b29a..3b0165fed65a 100644
--- a/pkgs/development/python-modules/sopel/default.nix
+++ b/pkgs/development/python-modules/sopel/default.nix
@@ -10,7 +10,6 @@
   praw,
   pyenchant,
   pytestCheckHook,
-  pythonOlder,
   pytz,
   sqlalchemy,
   xmltodict,
@@ -23,7 +22,7 @@ buildPythonPackage rec {
   version = "8.0.4";
   pyproject = true;
 
-  disabled = isPyPy || pythonOlder "3.7";
+  disabled = isPyPy;
 
   src = fetchPypi {
     inherit pname version;
