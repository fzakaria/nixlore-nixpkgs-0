From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_textsearch: 1.6.0 -> 1.6.1
Date: Mon, 07 Dec 2026 09:19:42 +0000
Message-ID: <598669.patch.950c5579ad84@nixpkgs.nixlore.dev>
In-Reply-To: <598669@nixpkgs.nixlore.dev>
References: <598669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598669/commits/950c5579ad841b0556737ec57336486983ced860
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_textsearch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
index 5170bc5ed567..0fc6bf0da9b4 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_textsearch";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "pg_textsearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/oWEGB5eIT/TWIai+/BSCOYmDwX2UVN7MXPBCvPAkVs=";
+    hash = "sha256-QpnZKFMxrmSFaAaLAGPiQ6YeR9/4Iay1Dh2mN4X7SR0=";
   };
 
   passthru.tests.extension = postgresqlTestExtension {
