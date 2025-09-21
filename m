From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dbt-common: 1.28.0-unstable-2025-08-14 -> 1.36.0-unstable-2025-11-10
Date: Sun, 21 Sep 2025 01:26:07 +0000
Message-ID: <444827.patch.b6244319e87b@nixpkgs.nixlore.dev>
In-Reply-To: <444827@nixpkgs.nixlore.dev>
References: <444827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444827/commits/b6244319e87bd90db3bff61bc7c7d57e1b2af127
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dbt-labs/dbt-common/blob/main/CHANGELOG.md
---
 pkgs/development/python-modules/dbt-common/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 173edf5b5d1f..a88166b0ee9b 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -30,25 +30,23 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.28.0-unstable-2025-08-14";
+  version = "1.36.0-unstable-2025-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "dd34e0a0565620863ff70c0b02421d84fcee8a02"; # They don't tag releases
-    hash = "sha256-hG6S+IIAR3Cu69oFapQUVoCdaiEQYeMQ/ekBuAXxPrI=";
+    rev = "e306773b935738838cedd52de762224330f9840e"; # They don't tag releases
+    hash = "sha256-LuM9St90M7yGIqYJZTNLNYGZ1Dva2o2z3Q6ZPw4HP8g=";
   };
 
   build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     "agate"
-    "deepdiff"
     # 0.6.x -> 0.7.2 doesn't seem too risky at a glance
     # https://pypi.org/project/isodate/0.7.2/
     "isodate"
-    "protobuf"
   ];
 
   dependencies = [
