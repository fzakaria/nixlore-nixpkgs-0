From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-money: 3.5.4 -> 3.6.0
Date: Fri, 13 Mar 2026 00:43:56 +0000
Message-ID: <499424.patch.dbcbc6ed87cc@nixpkgs.nixlore.dev>
In-Reply-To: <499424@nixpkgs.nixlore.dev>
References: <499424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499424/commits/dbcbc6ed87ccb72a936ad30a404b4cf1b7689653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-money/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-money/default.nix b/pkgs/development/python-modules/django-money/default.nix
index 0d7492045142..698cab66fe54 100644
--- a/pkgs/development/python-modules/django-money/default.nix
+++ b/pkgs/development/python-modules/django-money/default.nix
@@ -9,22 +9,19 @@
   pytestCheckHook,
   pytest-django,
   pytest-cov,
-  pythonOlder,
 }:
 buildPythonPackage rec {
   pname = "django-money";
-  version = "3.5.4";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-money";
     repo = "django-money";
     tag = version;
-    hash = "sha256-JqAZaiJ2zCb7Jwvumqi16IrQ6clmcw71WpPzbhE2Fms=";
+    hash = "sha256-VxAKTtrbDMRhiLxqjVYt7pLGl0sy9F1iwswP/hxQ01k=";
   };
 
-  disabled = pythonOlder "3.7";
-
   dependencies = [
     django
     certifi
