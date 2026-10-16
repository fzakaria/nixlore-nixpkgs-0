From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] postgresql19Packages.pg_hint_plan: init at 1.9.0
Date: Fri, 16 Oct 2026 07:06:59 +0000
Message-ID: <574736.patch.4595163f51b3@nixpkgs.nixlore.dev>
In-Reply-To: <574736@nixpkgs.nixlore.dev>
References: <574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574736/commits/4595163f51b30e2c229185bec5f2a6f2beae43b7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL15_1_9_0
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index 4b0fe6eb8a59..30f6de14c9df 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -7,6 +7,10 @@
 
 let
   sources = {
+    "19" = {
+      version = "1.9.0";
+      hash = "sha256-q6pFczgTp98+OiJKV3AVt3DK5lhKLFz3GCILG57K7Rw=";
+    };
     "18" = {
       version = "1.8.1";
       hash = "sha256-gUjOxq1LexasLJny2Y74ZmkKbJ7Jzb0dbETtRfnr8zc=";
