From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.lacuscore: 1.21.1 -> 1.24.7
Date: Thu, 28 May 2026 20:07:14 +0000
Message-ID: <525330.patch.e0fa08132ec8@nixpkgs.nixlore.dev>
In-Reply-To: <525330@nixpkgs.nixlore.dev>
References: <525330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525330/commits/e0fa08132ec83262495f971b3d12a428509ab6bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ail-project/LacusCore/releases/tag/v1.24.7
---
 pkgs/development/python-modules/lacuscore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lacuscore/default.nix b/pkgs/development/python-modules/lacuscore/default.nix
index fd787acd71cb..3d8f40441ca8 100644
--- a/pkgs/development/python-modules/lacuscore/default.nix
+++ b/pkgs/development/python-modules/lacuscore/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "lacuscore";
-  version = "1.21.1";
+  version = "1.24.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "LacusCore";
     tag = "v${version}";
-    hash = "sha256-I6Qh7AzcTYDxNmvgTNVVPSenLfAbdLawdiN8JrrF25s=";
+    hash = "sha256-3LI36/+Ib67IyG69ww3A295Mqjzi+t7RIT3DBBqLJok=";
   };
 
   pythonRelaxDeps = [
