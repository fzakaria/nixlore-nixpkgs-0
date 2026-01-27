From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.37.2-unstable-2026-01-20 -> 1.37.2-unstable-2026-01-22
Date: Tue, 27 Jan 2026 20:52:42 +0000
Message-ID: <484506.patch.88f543396ae2@nixpkgs.nixlore.dev>
In-Reply-To: <484506@nixpkgs.nixlore.dev>
References: <484506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484506/commits/88f543396ae22b7c5c9c639c0457b6a3149b5370
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 2fd8298b5a9e..1e1d0ee67d18 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.37.2-unstable-2026-01-20";
+  version = "1.37.2-unstable-2026-01-22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "84492782606974ecb52eecfcae0aa706cde8e270"; # They don't tag releases
-    hash = "sha256-QOWztrXeRJqGccsabzse5FWxwlxSdsgEjZ2W40mwAqE=";
+    rev = "5b331b9c50ca5fee959a9e4fa9ecca964549930c"; # They don't tag releases
+    hash = "sha256-OF4zKmKVHa9SdiQ1WRLvNoqQd3FWCUr5hK9ZYls9EsY=";
   };
 
   build-system = [ hatchling ];
