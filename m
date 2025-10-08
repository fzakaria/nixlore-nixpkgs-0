From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_graphql: 1.5.12-unstable-2025-09-01 -> 1.5.11
Date: Wed, 08 Oct 2025 12:46:00 +0000
Message-ID: <449910.patch.fd1dc1ad47a8@nixpkgs.nixlore.dev>
In-Reply-To: <449910@nixpkgs.nixlore.dev>
References: <449910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449910/commits/fd1dc1ad47a83c69f278e467288018b5ec6dfad9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_graphql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
index 36c6e5f4587e..ac92b1e5770b 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
@@ -11,7 +11,7 @@ buildPgrxExtension (finalAttrs: {
   cargo-pgrx = cargo-pgrx_0_16_0;
 
   pname = "pg_graphql";
-  version = "1.5.12-unstable-2025-09-01";
+  version = "1.5.11";
 
   src = fetchFromGitHub {
     owner = "supabase";
