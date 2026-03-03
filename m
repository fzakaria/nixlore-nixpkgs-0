From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_csv: 1.0.1 -> 1.0.2
Date: Tue, 03 Mar 2026 23:14:28 +0000
Message-ID: <496382.patch.3ab9e181b205@nixpkgs.nixlore.dev>
In-Reply-To: <496382@nixpkgs.nixlore.dev>
References: <496382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496382/commits/3ab9e181b2053260dd9cc8419c4936ef6a1e075a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_csv.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_csv.nix b/pkgs/servers/sql/postgresql/ext/pg_csv.nix
index 294269a79a85..0a2adb752e09 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_csv.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_csv.nix
@@ -7,13 +7,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_csv";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "PostgREST";
     repo = "pg_csv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hRTNFlNUmc3mjDf0wgn4CGmHoYPQ+2yfZApzooLwgW4=";
+    hash = "sha256-cfvHWwgpaGFN8idyU7OfdHfp6JuKNbPR1gS6WudsUHk=";
   };
 
   meta = {
