From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.clickhouse-sqlalchemy: correct package version
Date: Mon, 26 Oct 2026 10:49:02 +0000
Message-ID: <579175.patch.961a81cad7c1@nixpkgs.nixlore.dev>
In-Reply-To: <579175@nixpkgs.nixlore.dev>
References: <579175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579175/commits/961a81cad7c1180798dc2cff2e84f2de0f2a91d7
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-sqlalchemy/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
index f86149f398b4..26ff6eda3e79 100644
--- a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "clickhouse-sqlalchemy";
-  version = "0.3.2-unstable-2025-11-24";
+  version = "0.3.2-unstable-2025-11-25";
   pyproject = true;
   __structuredAttrs = true;
 
