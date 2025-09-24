From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snowflake-cli: use tag reference in changelog
Date: Wed, 24 Sep 2025 17:13:46 +0000
Message-ID: <445841.patch.c0495c9f0c19@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841/commits/c0495c9f0c195384dc42a4587c246170b9915ba8
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 521dc781b202..3821c9bc5db6 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -175,7 +175,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = {
-    changelog = "https://github.com/snowflakedb/snowflake-cli/blob/main/RELEASE-NOTES.md";
+    changelog = "https://github.com/snowflakedb/snowflake-cli/blob/${src.tag}/RELEASE-NOTES.md";
     homepage = "https://docs.snowflake.com/en/developer-guide/snowflake-cli-v2/index";
     description = "Command-line tool explicitly designed for developer-centric workloads in addition to SQL operations";
     license = lib.licenses.asl20;
