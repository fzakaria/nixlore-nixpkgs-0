From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.citus: 14.2.0 -> 14.4.1
Date: Mon, 07 Dec 2026 18:06:58 +0000
Message-ID: <598857.patch.bb96cb29a080@nixpkgs.nixlore.dev>
In-Reply-To: <598857@nixpkgs.nixlore.dev>
References: <598857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598857/commits/bb96cb29a08035b7b4101fb5b477eeb250ddf77b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
- https://github.com/citusdata/citus/releases/tag/v14.3.0
- https://github.com/citusdata/citus/releases/tag/v14.4.1
---
 pkgs/servers/sql/postgresql/ext/citus.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 8b58779efd65..bce1f10e1233 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -14,16 +14,16 @@ let
   # https://www.citusdata.com/updates/v12-0/#deprecated_features
   sources = {
     "18" = {
-      version = "14.2.0";
-      hash = "sha256-iJb+aUcTeN9BLil72/KG8jObU79Cmyl49UDz7iCUAMk=";
+      version = "14.4.1";
+      hash = "sha256-KDq0THLJxJCvGRCu+txHvFbQ9BUzNNSbT9fgIBTGCjA=";
     };
     "17" = {
-      version = "14.2.0";
-      hash = "sha256-iJb+aUcTeN9BLil72/KG8jObU79Cmyl49UDz7iCUAMk=";
+      version = "14.4.1";
+      hash = "sha256-KDq0THLJxJCvGRCu+txHvFbQ9BUzNNSbT9fgIBTGCjA=";
     };
     "16" = {
-      version = "14.2.0";
-      hash = "sha256-iJb+aUcTeN9BLil72/KG8jObU79Cmyl49UDz7iCUAMk=";
+      version = "14.4.1";
+      hash = "sha256-KDq0THLJxJCvGRCu+txHvFbQ9BUzNNSbT9fgIBTGCjA=";
     };
     "15" = {
       version = "13.4.0";
