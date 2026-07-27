From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_topn: 2.7.0 -> 2.7.1
Date: Mon, 27 Jul 2026 13:00:02 +0000
Message-ID: <546297.patch.15fea9b3bde6@nixpkgs.nixlore.dev>
In-Reply-To: <546297@nixpkgs.nixlore.dev>
References: <546297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546297/commits/15fea9b3bde642cd12653d4f17414a00b702eb11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_topn.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
index a0db77291f2f..1b54259a96f5 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_topn.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
@@ -7,13 +7,13 @@
 
 postgresqlBuildExtension rec {
   pname = "pg_topn";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "citusdata";
     repo = "postgresql-topn";
     tag = "v${version}";
-    hash = "sha256-lP6Iil/BUv4ga+co+oBpKv1FBqFuBGfNjueEolM6png=";
+    hash = "sha256-cQW3aGCN0BZB0gmwnUtQHz+Rjt1V38eGXsTNNm9o28U=";
   };
 
   meta = {
