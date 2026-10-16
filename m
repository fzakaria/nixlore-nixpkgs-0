From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresql15Packages.pg_hint_plan: 1.5.3 -> 1.5.4
Date: Fri, 16 Oct 2026 07:06:55 +0000
Message-ID: <574736.patch.6cb7a17fed95@nixpkgs.nixlore.dev>
In-Reply-To: <574736@nixpkgs.nixlore.dev>
References: <574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574736/commits/6cb7a17fed95962347441fdda6f7775faee191ba
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/ossc-db/pg_hint_plan/releases/tag/REL15_1_5_4
---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index e390ba00db74..7cb72f98981a 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -20,8 +20,8 @@ let
       hash = "sha256-WMmtnuGOvLwtiEmgHpYURC1k5NmkBiDg+PnQCIZp7Sk=";
     };
     "15" = {
-      version = "1.5.3";
-      hash = "sha256-jkU0zt1waPTdFrBLAxYNvlo+RwdhCtKQq7iqAuxthNA=";
+      version = "1.5.4";
+      hash = "sha256-YYdRc5XzhoEOA2M8bC4+DobDw1QMhLyDv2Li9X31pXY=";
     };
     "14" = {
       version = "1.4.5";
