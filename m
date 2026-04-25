From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.37.3-unstable-2026-03-27 -> 1.38.0-unstable-2026-05-29
Date: Sat, 25 Apr 2026 05:25:45 +0000
Message-ID: <513273.patch.0dc74e338d18@nixpkgs.nixlore.dev>
In-Reply-To: <513273@nixpkgs.nixlore.dev>
References: <513273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513273/commits/0dc74e338d1821625e596d889657109195997acc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 4740da8e661c..4db30568dd53 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.37.3-unstable-2026-03-27";
+  version = "1.38.0-unstable-2026-05-29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "db4a7b70486b5337bf0e387260211a418ac36936"; # They don't tag releases
-    hash = "sha256-FcnCg05z9yalhAU1eueZ0x+YEuAfCeYSUlecoEQvS6k=";
+    rev = "fccab625928bd2f3a1fa0125cba49e408a5aac79"; # They don't tag releases
+    hash = "sha256-xVDtTGr5xr3uN4wLHaKvijdrm4wuXcUlQx4RphqHon4=";
   };
 
   build-system = [ hatchling ];
