From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_safeupdate: 1.6 -> 1.6-unstable-2026-06-29
Date: Mon, 29 Jun 2026 18:02:28 +0000
Message-ID: <536747.patch.e50159e0ff63@nixpkgs.nixlore.dev>
In-Reply-To: <536747@nixpkgs.nixlore.dev>
References: <536747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536747/commits/e50159e0ff63a149ed2407aa7579127277246b0e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with PG19.
---
 pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
index 81de98b98bbc..a517e7a62c45 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
@@ -7,13 +7,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg-safeupdate";
-  version = "1.6";
+  version = "1.6-unstable-2026-06-29";
 
   src = fetchFromGitHub {
     owner = "eradman";
     repo = "pg-safeupdate";
-    tag = finalAttrs.version;
-    hash = "sha256-xky2tlb0EoKzyIYftVr7/2BYLdinhxHjXiVO3lR57MM=";
+    rev = "404fcd265f3242b432a16756bfdd078e3a4b6e0f";
+    hash = "sha256-8Y27TfcY6+QO2Fb9wi6zlKzHlDdlIB38/RffMV7MPF0=";
   };
 
   meta = {
