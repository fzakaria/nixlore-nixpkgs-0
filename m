From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] postgresqlPackages.tds_fdw: 2.0.5 -> 2.0.5-unstable-2026-07-21
Date: Thu, 19 Nov 2026 18:50:12 +0000
Message-ID: <590556.patch.909003da5e51@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556/commits/909003da5e51672201ac3fca6fb4f747c155f414
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest master has support for PG19 already.
---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index b223e6a4bdb4..6db8f15f2ca1 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -8,15 +8,15 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "tds_fdw";
-  version = "2.0.5";
+  version = "2.0.5-unstable-2026-07-21";
 
   buildInputs = [ freetds ];
 
   src = fetchFromGitHub {
     owner = "tds-fdw";
     repo = "tds_fdw";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4ecdErksaZ7SyCKzvSY5sD7rrKljq7BMn+gI9Yz49r0=";
+    rev = "6916ee63eca26311d7072c4977d9292b696ab049";
+    hash = "sha256-9lOCHU3Gl/mOeXJaCv2psoQM9pW4UuvrfHNcXipaHbc=";
   };
 
   meta = {
