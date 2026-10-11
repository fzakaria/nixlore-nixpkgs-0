From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.wal2jon: 2.6 -> 2.7
Date: Sun, 11 Oct 2026 10:04:31 +0000
Message-ID: <572757.patch.fcb9e3973833@nixpkgs.nixlore.dev>
In-Reply-To: <572757@nixpkgs.nixlore.dev>
References: <572757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572757/commits/fcb9e397383343e54cc55b49ea2b6a574d860028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/eulerto/wal2json/releases/tag/wal2json_2_7
---
 pkgs/servers/sql/postgresql/ext/wal2json.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
index 44a54bf17a9e..3aa405eb52b2 100644
--- a/pkgs/servers/sql/postgresql/ext/wal2json.nix
+++ b/pkgs/servers/sql/postgresql/ext/wal2json.nix
@@ -9,13 +9,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "wal2json";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "eulerto";
     repo = "wal2json";
     tag = "wal2json_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-+QoACPCKiFfuT2lJfSUmgfzC5MXf75KpSoc2PzPxKyM=";
+    hash = "sha256-9MgrR5szMoFskiyG162AuqNw3k+YznN/sjIAScLFP/8=";
   };
 
   makeFlags = [ "USE_PGXS=1" ];
