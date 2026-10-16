From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] postgresql16Packages.pg_hint_plan: 1.6.2 -> 1.6.3
Date: Fri, 16 Oct 2026 07:06:56 +0000
Message-ID: <574736.patch.070e331c4477@nixpkgs.nixlore.dev>
In-Reply-To: <574736@nixpkgs.nixlore.dev>
References: <574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574736/commits/070e331c44770d635874538f9c7dc1a93dd16ff5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL15_1_6_3
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index 7cb72f98981a..db342b7e3530 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-9GKqyrNpi80I4WWIiRN8zeXBm5bkRuzOWrZVfpYOzag=";
     };
     "16" = {
-      version = "1.6.2";
-      hash = "sha256-WMmtnuGOvLwtiEmgHpYURC1k5NmkBiDg+PnQCIZp7Sk=";
+      version = "1.6.3";
+      hash = "sha256-QwQvSoOx0eeZMNIm1GMGUynuWCvwl5myFaY0/IBKWcc=";
     };
     "15" = {
       version = "1.5.4";
