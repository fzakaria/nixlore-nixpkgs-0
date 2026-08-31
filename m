From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgactive: 2.1.8 -> 2.1.9
Date: Mon, 31 Aug 2026 21:14:59 +0000
Message-ID: <558554.patch.a83e1ef70fec@nixpkgs.nixlore.dev>
In-Reply-To: <558554@nixpkgs.nixlore.dev>
References: <558554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558554/commits/a83e1ef70fecdde53ddff8062da0ba7bf0cfa3fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgactive.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
index 46ce3c1d0cc2..b2172b497a4f 100644
--- a/pkgs/servers/sql/postgresql/ext/pgactive.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgactive.nix
@@ -8,13 +8,13 @@
 }:
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgactive";
-  version = "2.1.8";
+  version = "2.1.9";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "pgactive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XkGKhNF9ohfWluKYNGvTRSLgoOp6jYzyaL10BIj0igo=";
+    hash = "sha256-tiCd0YepVz4ZA62OaTtwLUhWG4pR4K6xg6BuyZK+iWc=";
   };
 
   nativeBuildInputs = [
