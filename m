From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] postgresqlPackages.pg_squeeze: 1.9.4 -> 1.9.6
Date: Thu, 19 Nov 2026 18:50:10 +0000
Message-ID: <590556.patch.45fd9cb001c1@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556/commits/45fd9cb001c17e36537b1b098b74511dfed50985
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/cybertec-postgresql/pg_squeeze/blob/778d170749988bdb00c1170d2dc5954540368e8b/NEWS#L1-L19
---
 pkgs/servers/sql/postgresql/ext/pg_squeeze.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
index e1b6fb42db98..6a18f4d0dc31 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
@@ -9,13 +9,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_squeeze";
-  version = "1.9.4";
+  version = "1.9.6";
 
   src = fetchFromGitHub {
     owner = "cybertec-postgresql";
     repo = "pg_squeeze";
     tag = "REL${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-AOhdl/EJNsQrl9ES/9flsVGy92KgpKV8no3etj0YzIk=";
+    hash = "sha256-FBIkg8DPBiXO1bO5eRdBUocA9ORtnmmCsKJ5Kmh7Ntc=";
   };
 
   passthru.updateScript = nix-update-script {
