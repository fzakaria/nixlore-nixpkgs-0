From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] postgresql18Packages.pg_hint_plan: 1.8.0 -> 1.8.1
Date: Fri, 16 Oct 2026 07:06:58 +0000
Message-ID: <574736.patch.c063b4955688@nixpkgs.nixlore.dev>
In-Reply-To: <574736@nixpkgs.nixlore.dev>
References: <574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574736/commits/c063b495568812e87e97c7a730b5b8743f17341d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL15_1_8_1
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index e2742e38487c..4b0fe6eb8a59 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -8,8 +8,8 @@
 let
   sources = {
     "18" = {
-      version = "1.8.0";
-      hash = "sha256-QsDppGN5TE7CSii3mNmwqT/riNNjyRTJk6d6Xcf0JMw=";
+      version = "1.8.1";
+      hash = "sha256-gUjOxq1LexasLJny2Y74ZmkKbJ7Jzb0dbETtRfnr8zc=";
     };
     "17" = {
       version = "1.7.2";
