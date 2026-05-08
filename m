From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wtforms: 3.2.1 -> 3.3.0b3
Date: Fri, 08 May 2026 15:32:29 +0000
Message-ID: <518111.patch.ff398003d040@nixpkgs.nixlore.dev>
In-Reply-To: <518111@nixpkgs.nixlore.dev>
References: <518111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518111/commits/ff398003d04064564475687f85b8554b9a4327d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtforms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
index a61ddc582b48..0d95f1976858 100644
--- a/pkgs/development/python-modules/wtforms/default.nix
+++ b/pkgs/development/python-modules/wtforms/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "wtforms";
-  version = "3.2.1";
+  version = "3.3.0b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtforms";
     repo = "wtforms";
     tag = version;
-    hash = "sha256-jwjP/wkk8MdNJbPE8MlkrH4DyR304Ju41nN4lMo3jFs=";
+    hash = "sha256-h+rzhFPN+N4Jxs9lugvWqNy2eXkXtSCpMW3wp2KgrFk=";
   };
 
   nativeBuildInputs = [
