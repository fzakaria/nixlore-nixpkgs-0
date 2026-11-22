From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-postgres: 1.11.0 -> 1.17.3
Date: Sun, 22 Nov 2026 22:22:31 +0000
Message-ID: <591885.patch.aedec5b85748@nixpkgs.nixlore.dev>
In-Reply-To: <591885@nixpkgs.nixlore.dev>
References: <591885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591885/commits/aedec5b857485022cd0a8d0a85b6341add68e71d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-postgres/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index 26983259c435..84b1162cf309 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "dbt-postgres";
-  version = "1.11.0";
+  version = "1.17.3";
   pyproject = true;
 
   src = fetchFromGitHub {
