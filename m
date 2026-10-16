From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] postgresql17Packages.pg_hint_plan: 1.7.1 -> 1.7.2
Date: Fri, 16 Oct 2026 07:06:57 +0000
Message-ID: <574736.patch.3c0c623af89b@nixpkgs.nixlore.dev>
In-Reply-To: <574736@nixpkgs.nixlore.dev>
References: <574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574736/commits/3c0c623af89ba59f579ec2c1ffeede89cfcfbec3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL15_1_7_2
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index db342b7e3530..e2742e38487c 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -12,8 +12,8 @@ let
       hash = "sha256-QsDppGN5TE7CSii3mNmwqT/riNNjyRTJk6d6Xcf0JMw=";
     };
     "17" = {
-      version = "1.7.1";
-      hash = "sha256-9GKqyrNpi80I4WWIiRN8zeXBm5bkRuzOWrZVfpYOzag=";
+      version = "1.7.2";
+      hash = "sha256-ueC0Ml7d5eop/DbIUeUji9MblKvEtX3DDZ1dUefMMu4=";
     };
     "16" = {
       version = "1.6.3";
