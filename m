From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtawesome: 1.4.1 -> 1.4.2
Date: Mon, 13 Apr 2026 11:33:44 +0000
Message-ID: <509528.patch.be0578448762@nixpkgs.nixlore.dev>
In-Reply-To: <509528@nixpkgs.nixlore.dev>
References: <509528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509528/commits/be0578448762c93a7b20d45c2f997bba4a2c811b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtawesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtawesome/default.nix b/pkgs/development/python-modules/qtawesome/default.nix
index 9542f065017d..c95d2b166f38 100644
--- a/pkgs/development/python-modules/qtawesome/default.nix
+++ b/pkgs/development/python-modules/qtawesome/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "qtawesome";
-  version = "1.4.1";
+  version = "1.4.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "spyder-ide";
     repo = "qtawesome";
     tag = "v${version}";
-    hash = "sha256-CdELoMML7j9m1HrAY8MhKcYx5Q4xuEMZIBeyzQnRQtk=";
+    hash = "sha256-wnroQ4PuF/UIUHzwYAmhAKOHEHszCgbuqlXC8p61cps=";
   };
 
   propagatedBuildInputs = [
