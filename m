From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clickhouse-sqlalchemy: 0.3.2-unstable-2025-11-24 -> 0.3.2
Date: Thu, 22 Oct 2026 01:00:19 +0000
Message-ID: <577147.patch.9a2ca2e64a7a@nixpkgs.nixlore.dev>
In-Reply-To: <577147@nixpkgs.nixlore.dev>
References: <577147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577147/commits/9a2ca2e64a7a3ca4d7dc6d174c0917593f0f2baa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-sqlalchemy/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
index debf90437c81..0d49074eb909 100644
--- a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "clickhouse-sqlalchemy";
-  version = "0.3.2-unstable-2025-11-24";
+  version = "0.3.2";
   pyproject = true;
   __structuredAttrs = true;
 
