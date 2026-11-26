From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake-cli: 3.33.0 -> 3.35.0
Date: Thu, 26 Nov 2026 07:25:38 +0000
Message-ID: <593471.patch.b3fa898957e4@nixpkgs.nixlore.dev>
In-Reply-To: <593471@nixpkgs.nixlore.dev>
References: <593471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593471/commits/b3fa898957e4f5fc60026b89930be09926ce5676
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index e33dc1d844ed..943646d977f9 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -89,14 +89,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snowflake-cli";
-  version = "3.33.0";
+  version = "3.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
     repo = "snowflake-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9E/TYnCC3+1hsZvkN4ceL+N/xmvJoWv3OJJc+G3tPPM=";
+    hash = "sha256-oY01bxaxT4WbZDl1PCHBPzdvKYVPUKK/TdsdJcm/eYg=";
   };
 
   build-system = with python3Packages; [
