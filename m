From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_csv: 1.0 -> 1.0.1
Date: Sun, 14 Sep 2025 11:40:15 +0000
Message-ID: <442891.patch.80d0c19413e6@nixpkgs.nixlore.dev>
In-Reply-To: <442891@nixpkgs.nixlore.dev>
References: <442891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442891/commits/80d0c19413e6631a989be8b22d761aebb817090f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_csv.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_csv.nix b/pkgs/servers/sql/postgresql/ext/pg_csv.nix
index 89629c97b2f9..294269a79a85 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_csv.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_csv.nix
@@ -7,13 +7,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_csv";
-  version = "1.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "PostgREST";
     repo = "pg_csv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sw9eMpzz+suotJQ2KHgT0dQAF8OGFojJIhOC8tZ750o=";
+    hash = "sha256-hRTNFlNUmc3mjDf0wgn4CGmHoYPQ+2yfZApzooLwgW4=";
   };
 
   meta = {
