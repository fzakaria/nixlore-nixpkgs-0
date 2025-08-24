From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.23.0-unstable-2025-04-21 -> 1.3.0
Date: Sun, 24 Aug 2025 03:35:17 +0000
Message-ID: <436347.patch.6a02755720aa@nixpkgs.nixlore.dev>
In-Reply-To: <436347@nixpkgs.nixlore.dev>
References: <436347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436347/commits/6a02755720aae5ac0373d20b93ced0b379661b27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 2bcc80d74e12..d2c0d809a699 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.23.0-unstable-2025-04-21";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
