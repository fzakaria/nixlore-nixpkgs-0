From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_textsearch: 1.5.1 -> 1.6.0
Date: Mon, 23 Nov 2026 17:55:30 +0000
Message-ID: <592204.patch.6d229b996a3f@nixpkgs.nixlore.dev>
In-Reply-To: <592204@nixpkgs.nixlore.dev>
References: <592204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592204/commits/6d229b996a3f2f7e41b6020d75a7fa74aaac9468
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_textsearch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
index a8af9731f156..5170bc5ed567 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_textsearch";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "pg_textsearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ot/P4D2p0rL3Al6JYAZt9f8ADooXwuTF2lkufLbPFVo=";
+    hash = "sha256-/oWEGB5eIT/TWIai+/BSCOYmDwX2UVN7MXPBCvPAkVs=";
   };
 
   passthru.tests.extension = postgresqlTestExtension {
