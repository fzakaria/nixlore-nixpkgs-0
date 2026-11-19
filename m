From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] postgresqlPackages.pg_bigm: 1.2-20250903 -> 1.2-20261118
Date: Thu, 19 Nov 2026 18:50:09 +0000
Message-ID: <590556.patch.8fe2c5646ca0@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556/commits/8fe2c5646ca0bf673b9127fe969c1b8a825e6396
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/pgbigm/pg_bigm/releases/tag/v1.2-20261118
---
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index 2635113d73c2..b47fefc0edf6 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -7,13 +7,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_bigm";
-  version = "1.2-20250903";
+  version = "1.2-20261118";
 
   src = fetchFromGitHub {
     owner = "pgbigm";
     repo = "pg_bigm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8V+sGebagYxXW1o2k2cNlGG4cFOObdRAvqCXKyR95hI=";
+    hash = "sha256-6A3H904GKQJ0MEp4Fa0lJUqPVlEePYgka3cCY2cf4NA=";
   };
 
   makeFlags = [ "USE_PGXS=1" ];
