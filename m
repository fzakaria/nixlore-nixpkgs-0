From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.system_stats: fix meta.changelog
Date: Sat, 11 Apr 2026 13:10:39 +0000
Message-ID: <508965.patch.8f240b059484@nixpkgs.nixlore.dev>
In-Reply-To: <508965@nixpkgs.nixlore.dev>
References: <508965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508965/commits/8f240b059484b4a6d190cc9ef791b782e27e2930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this file was never actually a thing, somebody probably
copied this over from somewhere else...
---
 pkgs/servers/sql/postgresql/ext/system_stats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/system_stats.nix b/pkgs/servers/sql/postgresql/ext/system_stats.nix
index 5d6a34ebf4ab..21404f83bbd7 100644
--- a/pkgs/servers/sql/postgresql/ext/system_stats.nix
+++ b/pkgs/servers/sql/postgresql/ext/system_stats.nix
@@ -20,7 +20,7 @@ postgresqlBuildExtension (finalAttrs: {
   meta = {
     description = "Postgres extension for exposing system metrics such as CPU, memory and disk information";
     homepage = "https://github.com/EnterpriseDB/system_stats";
-    changelog = "https://github.com/EnterpriseDB/system_stats/raw/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/EnterpriseDB/system_stats/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ shivaraj-bh ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
