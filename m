From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.37.2-unstable-2026-01-22 -> 1.37.2-unstable-2026-02-16
Date: Wed, 18 Feb 2026 08:18:19 +0000
Message-ID: <491669.patch.c147fb5eca15@nixpkgs.nixlore.dev>
In-Reply-To: <491669@nixpkgs.nixlore.dev>
References: <491669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491669/commits/c147fb5eca15649dea0956313a8fe7517e80d013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 1e1d0ee67d18..ef8b3b25c92c 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.37.2-unstable-2026-01-22";
+  version = "1.37.2-unstable-2026-02-16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "5b331b9c50ca5fee959a9e4fa9ecca964549930c"; # They don't tag releases
-    hash = "sha256-OF4zKmKVHa9SdiQ1WRLvNoqQd3FWCUr5hK9ZYls9EsY=";
+    rev = "db568b8aa2d7c081f36a144c379668dd65007803"; # They don't tag releases
+    hash = "sha256-FIc98xjdmEQ8QJQwvEktj7oT/hJwwqCg4agpR4gaZIc=";
   };
 
   build-system = [ hatchling ];
