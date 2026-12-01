From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.plpgsql_check: 2.11.0 -> 2.11.1
Date: Tue, 01 Dec 2026 12:27:45 +0000
Message-ID: <596086.patch.a86e7adcccd1@nixpkgs.nixlore.dev>
In-Reply-To: <596086@nixpkgs.nixlore.dev>
References: <596086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596086/commits/a86e7adcccd16da452115e7448317ec85e216972
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/plpgsql_check.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
index 7e79c450fc7c..f8924c6dbec5 100644
--- a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
+++ b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "plpgsql-check";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "okbob";
     repo = "plpgsql_check";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bo3jAIFnb1vYAiPGJ/OUwqI/4Hq2jienMoz2sEapHtQ=";
+    hash = "sha256-2IopKRKgBeyzwVhuB4jK+rgmlRBk0LQjKz2PoCAXlGM=";
   };
 
   passthru.tests.extension = postgresqlTestExtension {
