From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_repack: 1.5.2 -> 1.5.3
Date: Sun, 02 Nov 2025 10:19:22 +0000
Message-ID: <457762.patch.325198bba9e4@nixpkgs.nixlore.dev>
In-Reply-To: <457762@nixpkgs.nixlore.dev>
References: <457762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457762/commits/325198bba9e47c9753e92339b2abeceec241b1aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_repack.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index 8131f5d49ed8..d56ef90deba4 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -10,7 +10,7 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_repack";
-  version = "1.5.2";
+  version = "1.5.3";
 
   buildInputs = postgresql.buildInputs;
 
@@ -18,7 +18,7 @@ postgresqlBuildExtension (finalAttrs: {
     owner = "reorg";
     repo = "pg_repack";
     tag = "ver_${finalAttrs.version}";
-    hash = "sha256-wfjiLkx+S3zVrAynisX1GdazueVJ3EOwQEPcgUQt7eA=";
+    hash = "sha256-Ufh/dKrKumRKeQ/CpwvxbjAmgILAn04BduPZMRvS+nU=";
   };
 
   passthru.updateScript = gitUpdater {
