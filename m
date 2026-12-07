From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.tds_fdw: 2.0.5-unstable-2026-07-21 -> 2.0.6
Date: Mon, 07 Dec 2026 11:10:51 +0000
Message-ID: <598717.patch.3db4c4fef666@nixpkgs.nixlore.dev>
In-Reply-To: <598717@nixpkgs.nixlore.dev>
References: <598717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598717/commits/3db4c4fef666e0814cdafc3e5f3009170ea95653
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index 6db8f15f2ca1..9e467c462475 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -8,15 +8,15 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "tds_fdw";
-  version = "2.0.5-unstable-2026-07-21";
+  version = "2.0.6";
 
   buildInputs = [ freetds ];
 
   src = fetchFromGitHub {
     owner = "tds-fdw";
     repo = "tds_fdw";
-    rev = "6916ee63eca26311d7072c4977d9292b696ab049";
-    hash = "sha256-9lOCHU3Gl/mOeXJaCv2psoQM9pW4UuvrfHNcXipaHbc=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-fu2zYFPyPcCxvZNP1TNlZxXpUzDfVV3ETa8H4QXN1NI=";
   };
 
   meta = {
