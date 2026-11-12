From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_background: 2.0.4 -> 2.0.5
Date: Thu, 12 Nov 2026 16:03:57 +0000
Message-ID: <587253.patch.bfc6d1f58807@nixpkgs.nixlore.dev>
In-Reply-To: <587253@nixpkgs.nixlore.dev>
References: <587253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587253/commits/bfc6d1f588075776a6f07d9902098410c1c76a1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_background.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_background.nix b/pkgs/servers/sql/postgresql/ext/pg_background.nix
index 7a3abc7b25bc..62f282d20325 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_background.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_background.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_background";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "vibhorkum";
     repo = "pg_background";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s/8IZawoUbZfRYaG+8tledku2ZUg8D17cxQIVgRQN6E=";
+    hash = "sha256-s5+SE1JaJsveMsZYtQO1BMxGzhB/uY/ybJXWGwWSe4o=";
   };
 
   buildInputs = postgresql.buildInputs;
