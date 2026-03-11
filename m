From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: Remove my maintainer status from some modules
Date: Wed, 11 Mar 2026 18:55:38 +0000
Message-ID: <498990.patch.a66ed0bc04ce@nixpkgs.nixlore.dev>
In-Reply-To: <498990@nixpkgs.nixlore.dev>
References: <498990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498990/commits/a66ed0bc04cec8274fd0bc8a799949d0bf5cacbb
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freshrss.nix | 1 -
 nixos/tests/docuseal-postgres.nix            | 1 -
 nixos/tests/docuseal-sqlite.nix              | 1 -
 nixos/tests/freshrss/caddy-sqlite.nix        | 1 -
 nixos/tests/freshrss/nginx-sqlite.nix        | 1 -
 nixos/tests/freshrss/pgsql.nix               | 1 -
 6 files changed, 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 93306104c630..8231fd8218f5 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -23,7 +23,6 @@ let
 in
 {
   meta.maintainers = with maintainers; [
-    etu
     stunkymonkey
     mattchrist
   ];
diff --git a/nixos/tests/docuseal-postgres.nix b/nixos/tests/docuseal-postgres.nix
index 2cdd337a9135..d1fbc504c3de 100644
--- a/nixos/tests/docuseal-postgres.nix
+++ b/nixos/tests/docuseal-postgres.nix
@@ -2,7 +2,6 @@
 {
   name = "docuseal";
   meta.maintainers = with lib.maintainers; [
-    etu
     stunkymonkey
   ];
 
diff --git a/nixos/tests/docuseal-sqlite.nix b/nixos/tests/docuseal-sqlite.nix
index fcce7edf7127..64f813e38077 100644
--- a/nixos/tests/docuseal-sqlite.nix
+++ b/nixos/tests/docuseal-sqlite.nix
@@ -2,7 +2,6 @@
 {
   name = "docuseal";
   meta.maintainers = with lib.maintainers; [
-    etu
     stunkymonkey
   ];
 
diff --git a/nixos/tests/freshrss/caddy-sqlite.nix b/nixos/tests/freshrss/caddy-sqlite.nix
index ebee8a06446d..be56795152a5 100644
--- a/nixos/tests/freshrss/caddy-sqlite.nix
+++ b/nixos/tests/freshrss/caddy-sqlite.nix
@@ -2,7 +2,6 @@
 {
   name = "freshrss-caddy-sqlite";
   meta.maintainers = with lib.maintainers; [
-    etu
     stunkymonkey
   ];
 
diff --git a/nixos/tests/freshrss/nginx-sqlite.nix b/nixos/tests/freshrss/nginx-sqlite.nix
index 9c025523ea6d..ab9a4dc704d3 100644
--- a/nixos/tests/freshrss/nginx-sqlite.nix
+++ b/nixos/tests/freshrss/nginx-sqlite.nix
@@ -2,7 +2,6 @@
 {
   name = "freshrss-nginx-sqlite";
   meta.maintainers = with lib.maintainers; [
-    etu
     stunkymonkey
   ];
 
diff --git a/nixos/tests/freshrss/pgsql.nix b/nixos/tests/freshrss/pgsql.nix
index ec9864499fad..35046463bcd2 100644
--- a/nixos/tests/freshrss/pgsql.nix
+++ b/nixos/tests/freshrss/pgsql.nix
@@ -2,7 +2,6 @@
 {
   name = "freshrss-pgsql";
   meta.maintainers = with lib.maintainers; [
-    etu
     stunkymonkey
   ];
 
