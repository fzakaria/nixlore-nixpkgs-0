From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] postgresqlPackages.pg_bigm: fix homepage
Date: Fri, 25 Sep 2026 22:34:01 +0000
Message-ID: <566990.patch.aed0976c7c13@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/aed0976c7c13106cbbac51e8cdfce71d7de5eebc
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index 1cf6ea0a1547..2635113d73c2 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -20,7 +20,7 @@ postgresqlBuildExtension (finalAttrs: {
 
   meta = {
     description = "Text similarity measurement and index searching based on bigrams";
-    homepage = "https://pgbigm.osdn.jp/";
+    homepage = "https://github.com/pgbigm/pg_bigm";
     maintainers = [ ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
