From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] python3Packages.mezzanine: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:47 +0000
Message-ID: <479981.patch.93e1b4b570bf@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/93e1b4b570bfef7aaddd02392f93748fee4bb3cb
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mezzanine/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mezzanine/default.nix b/pkgs/development/python-modules/mezzanine/default.nix
index 08be1bf506e2..1c3ba200b8bb 100644
--- a/pkgs/development/python-modules/mezzanine/default.nix
+++ b/pkgs/development/python-modules/mezzanine/default.nix
@@ -14,7 +14,6 @@
   pytestCheckHook,
   pytest-cov-stub,
   pytest-django,
-  pythonOlder,
   pytz,
   requests,
   requests-oauthlib,
@@ -28,7 +27,7 @@ buildPythonPackage rec {
   version = "6.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7" || isPyPy;
+  disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "stephenmcd";
