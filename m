From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-flags: 5.0.14 -> 5.2.0
Date: Fri, 13 Mar 2026 01:05:08 +0000
Message-ID: <499429.patch.192520c0296d@nixpkgs.nixlore.dev>
In-Reply-To: <499429@nixpkgs.nixlore.dev>
References: <499429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499429/commits/192520c0296de42ef9f2846fe0ce038a34818a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-flags/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-flags/default.nix b/pkgs/development/python-modules/django-flags/default.nix
index 32213502950e..a239a4aa7988 100644
--- a/pkgs/development/python-modules/django-flags/default.nix
+++ b/pkgs/development/python-modules/django-flags/default.nix
@@ -10,26 +10,23 @@
   pytestCheckHook,
   setuptools-scm,
   setuptools,
-  pythonOlder,
 }:
 buildPythonPackage rec {
   pname = "django-flags";
-  version = "5.0.14";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cfpb";
     repo = "django-flags";
     tag = version;
-    hash = "sha256-0IOcpl8OamNlalqNqMvmx/bkuIkaNnLwCD7nFclR8S4=";
+    hash = "sha256-4UOueNXfDouTqpLpG391zcGHTTJ8GfznYmEl33YKdv8=";
   };
 
   dependencies = [
     django
   ];
 
-  disabled = pythonOlder "3.8";
-
   build-system = [
     setuptools
     setuptools-scm
