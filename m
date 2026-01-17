From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/65] python3Packages.automate-home: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:20 +0000
Message-ID: <481065.patch.c35ee0149e2f@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/c35ee0149e2f98c45bb151f3d4d4007d970dccb3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/automate-home/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/automate-home/default.nix b/pkgs/development/python-modules/automate-home/default.nix
index a6bb1e91233e..5c612efc7144 100644
--- a/pkgs/development/python-modules/automate-home/default.nix
+++ b/pkgs/development/python-modules/automate-home/default.nix
@@ -8,7 +8,6 @@
   hiredis,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   pytz,
   pyyaml,
   setuptools,
@@ -20,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   # Typing issue
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.12";
+  disabled = pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
