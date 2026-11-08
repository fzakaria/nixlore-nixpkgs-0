From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/59] python3Packages.clickhouse-sqlalchemy: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:29 +0000
Message-ID: <584769.patch.ea43e4bb97e3@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/ea43e4bb97e3be0a785c54f8eebb07e9cf3d39b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/clickhouse-sqlalchemy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
index 26ff6eda3e79..af0fbea54ab1 100644
--- a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage (finalAttrs: {
   pname = "clickhouse-sqlalchemy";
   version = "0.3.2-unstable-2025-11-25";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "xzkostyan";
