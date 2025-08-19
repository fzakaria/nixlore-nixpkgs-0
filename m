From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresql14Packages.pg_hint_plan: 1.4.2 -> 1.4.4
Date: Tue, 19 Aug 2025 08:19:37 +0000
Message-ID: <434936.patch.ab77613cf74e@nixpkgs.nixlore.dev>
In-Reply-To: <434936@nixpkgs.nixlore.dev>
References: <434936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434936/commits/ab77613cf74e87e24dff780b412097488b19d080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL14_1_4_3
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL14_1_4_4
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index 8050a1d2b9e7..92cf3b6cdc84 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -21,8 +21,8 @@ let
       hash = "sha256-o8Hepf/Mc1ClRTLZ6PBdqU4jSdlz+ijVgl2vJKmIc6M=";
     };
     "14" = {
-      version = "1.4.2";
-      hash = "sha256-nGyKcNY57RdQdZKSaBPk2/YbT0Annz1ZevH0lKswdhA=";
+      version = "1.4.4";
+      hash = "sha256-8rJ4Ck0Axf9zKhOXaJ4EA/M783YZRLuWx+GMGccadVo=";
     };
     "13" = {
       version = "1.3.11";
