From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] postgresql14Packages.pg_hint_plan: 1.4.4 -> 1.4.5
Date: Fri, 16 Oct 2026 07:06:54 +0000
Message-ID: <574736.patch.41ed6a318f53@nixpkgs.nixlore.dev>
In-Reply-To: <574736@nixpkgs.nixlore.dev>
References: <574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574736/commits/41ed6a318f53565679d997f9cb29f8422953e33f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL14_1_4_5
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index 6795b16692da..e390ba00db74 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -24,8 +24,8 @@ let
       hash = "sha256-jkU0zt1waPTdFrBLAxYNvlo+RwdhCtKQq7iqAuxthNA=";
     };
     "14" = {
-      version = "1.4.4";
-      hash = "sha256-8rJ4Ck0Axf9zKhOXaJ4EA/M783YZRLuWx+GMGccadVo=";
+      version = "1.4.5";
+      hash = "sha256-HyFmdI1ozjaqgt6ni+T0+0DA08k/otlyZ0UP/Ex9YZw=";
     };
   };
 
