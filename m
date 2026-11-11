From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_graphql: 1.6.2 -> 1.6.3
Date: Wed, 11 Nov 2026 22:38:49 +0000
Message-ID: <586949.patch.3db88d71dd28@nixpkgs.nixlore.dev>
In-Reply-To: <586949@nixpkgs.nixlore.dev>
References: <586949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586949/commits/3db88d71dd28893745a6feb35777da763ae21d56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_graphql.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
index 56619d8bcf36..6b74ceac6b38 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
@@ -11,16 +11,16 @@ buildPgrxExtension (finalAttrs: {
   cargo-pgrx = cargo-pgrx_0_19_0;
 
   pname = "pg_graphql";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "pg_graphql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/qpAfou/shsLKyUmJsya/Zph9nhdtQwXOcXpqmsOnIw=";
+    hash = "sha256-fQJumk5P9C6NqyS2FmUFeOS24Rp89upyVUyyT87pPOg=";
   };
 
-  cargoHash = "sha256-j22VUErDuNePK3Ut5bPDnSGpOpC+wSqqM/kJD+fASyQ=";
+  cargoHash = "sha256-Gmsa6drTwtEhAZuXYaA6MlhFoGP9NM8877teGQ72nuM=";
 
   # pgrx tests try to install the extension into postgresql nix store
   doCheck = false;
