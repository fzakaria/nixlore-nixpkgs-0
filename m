From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-tests-adapter: 1.20.0 -> 1.17.3
Date: Mon, 16 Nov 2026 01:30:34 +0000
Message-ID: <588840.patch.ad24c533012f@nixpkgs.nixlore.dev>
In-Reply-To: <588840@nixpkgs.nixlore.dev>
References: <588840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588840/commits/ad24c533012ffa6469c3cf3438eb216a557ef8ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-tests-adapter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-tests-adapter/default.nix b/pkgs/development/python-modules/dbt-tests-adapter/default.nix
index 21d15955edb2..6e1f8f0b4c6c 100644
--- a/pkgs/development/python-modules/dbt-tests-adapter/default.nix
+++ b/pkgs/development/python-modules/dbt-tests-adapter/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "dbt-tests-adapter";
-  version = "1.20.0";
+  version = "1.17.3";
   pyproject = true;
 
   src = fetchFromGitHub {
