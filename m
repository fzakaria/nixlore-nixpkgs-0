From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.citus: add anish as maintainer
Date: Sun, 27 Sep 2026 20:10:11 +0000
Message-ID: <567619.patch.567af362b96d@nixpkgs.nixlore.dev>
In-Reply-To: <567619@nixpkgs.nixlore.dev>
References: <567619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567619/commits/567af362b96d3bd2d54a83783ebb1a59c8cd0220
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/citus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 7dd9874a2821..0eb7b7cb9634 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -78,7 +78,7 @@ postgresqlBuildExtension (finalAttrs: {
     homepage = "https://www.citusdata.com/";
     changelog = "https://github.com/citusdata/citus/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ anish ];
     inherit (postgresql.meta) platforms;
   };
 })
