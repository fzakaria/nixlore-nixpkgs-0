From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.dbt-common: 1.36.0-unstable-2025-11-10 -> 1.37.2-unstable-2025-12-15
Date: Tue, 30 Dec 2025 00:32:19 +0000
Message-ID: <475186.patch.30e12b6dfafb@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/30e12b6dfafbe463c68bb944ab9bcd9d2dbc7a9d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index a88166b0ee9b..092ab62a40ae 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.36.0-unstable-2025-11-10";
+  version = "1.37.2-unstable-2025-12-15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "e306773b935738838cedd52de762224330f9840e"; # They don't tag releases
-    hash = "sha256-LuM9St90M7yGIqYJZTNLNYGZ1Dva2o2z3Q6ZPw4HP8g=";
+    rev = "88b14473573d0e4e8c3b02d6ee573d346c84b0db"; # They don't tag releases
+    hash = "sha256-NnuYga3pHo0dIg6nr15DQINskF1bkKGfWXcUaEK38Kc=";
   };
 
   build-system = [ hatchling ];
