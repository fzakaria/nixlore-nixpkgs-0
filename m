From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/53] postgresqlPackages.pgmq: update GitHub owner name
Date: Thu, 30 Apr 2026 00:13:00 +0000
Message-ID: <514908.patch.058e8a88d00a@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/058e8a88d00aeee00e87efb44f8960c9af4bcc56
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgmq.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgmq.nix b/pkgs/servers/sql/postgresql/ext/pgmq.nix
index 91ed2fc4fefc..c3a9eedb7ca0 100644
--- a/pkgs/servers/sql/postgresql/ext/pgmq.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgmq.nix
@@ -10,7 +10,7 @@ postgresqlBuildExtension (finalAttrs: {
   version = "1.11.1";
 
   src = fetchFromGitHub {
-    owner = "tembo-io";
+    owner = "pgmq";
     repo = "pgmq";
     tag = "v${finalAttrs.version}";
     hash = "sha256-BPOrQ7HcgTaTJIRzWUCG3iJN3mUjwIxa/wPxvJ1l4o4=";
@@ -23,7 +23,7 @@ postgresqlBuildExtension (finalAttrs: {
   meta = {
     description = "Lightweight message queue like AWS SQS and RSMQ but on Postgres";
     homepage = "https://tembo.io/pgmq";
-    changelog = "https://github.com/tembo-io/pgmq/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/pgmq/pgmq/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ takeda ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
