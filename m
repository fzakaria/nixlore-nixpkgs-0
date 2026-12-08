From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-snowflake: 1.12.5 -> 1.12.6
Date: Tue, 08 Dec 2026 16:15:42 +0000
Message-ID: <599469.patch.61f33606bf9e@nixpkgs.nixlore.dev>
In-Reply-To: <599469@nixpkgs.nixlore.dev>
References: <599469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599469/commits/61f33606bf9e4acb479631106fd55bad669423c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-snowflake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 61c131302e69..e67c755609ce 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dbt-snowflake";
-  version = "1.12.5";
+  version = "1.12.6";
   pyproject = true;
 
   # missing tags on GitHub
   src = fetchPypi {
     pname = "dbt_snowflake";
     inherit (finalAttrs) version;
-    hash = "sha256-Ysm6Sujp3YecPBpkJwncIVripkS97fUu3zklCmdh3I0=";
+    hash = "sha256-SADOKq/yz9fggSCufxq8GTYkRoGmJJPqgy2k6GAjwzo=";
   };
 
   pythonRelaxDeps = [
