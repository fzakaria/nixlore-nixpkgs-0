From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyinstaller-versionfile: 3.0.1 -> 3.1.0
Date: Mon, 03 Aug 2026 21:57:15 +0000
Message-ID: <548950.patch.addc0b395354@nixpkgs.nixlore.dev>
In-Reply-To: <548950@nixpkgs.nixlore.dev>
References: <548950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548950/commits/addc0b3953545b349770d20d340535d56eb386f5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinstaller-versionfile/default.nix    | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller-versionfile/default.nix b/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
index 7adaae611191..7635224d4a6f 100644
--- a/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
+++ b/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pyinstaller-versionfile";
-  version = "3.0.1";
+  version = "3.1.0";
 
   pyproject = true;
 
@@ -18,13 +18,9 @@ buildPythonPackage rec {
     owner = "DudeNr33";
     repo = "pyinstaller-versionfile";
     tag = "v${version}";
-    hash = "sha256-UNrXP5strO6LIkIM3etBo1+Vm+1lR5wF0VfKtZYRoYc=";
+    hash = "sha256-L94MrZjCOw2Cxj0kF+F35TixVNJUi1sK99FG9+CzaIg=";
   };
 
-  preBuild = ''
-    touch requirements.txt
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
