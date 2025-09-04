From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.28.0-unstable-2025-08-14 -> 1.34.0
Date: Thu, 04 Sep 2025 10:08:07 +0000
Message-ID: <440109.patch.ff4dfd8d9ec4@nixpkgs.nixlore.dev>
In-Reply-To: <440109@nixpkgs.nixlore.dev>
References: <440109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440109/commits/ff4dfd8d9ec451edfb76d29098f3a246389ddf44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 3f44d1da7e43..899c9aef36fa 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage {
   pname = "dbt-common";
-  version = "1.28.0-unstable-2025-08-14";
+  version = "1.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
