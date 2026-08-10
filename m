From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonSchemaCatalogs.json-schema: set version to 07
Date: Mon, 10 Aug 2026 09:43:32 +0000
Message-ID: <551078.patch.77082bc93c06@nixpkgs.nixlore.dev>
In-Reply-To: <551078@nixpkgs.nixlore.dev>
References: <551078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551078/commits/77082bc93c06b7f39837caa7e527e33f43b3bf4e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the latest draft revision included in here not perfect but better than nothing.
---
 pkgs/data/json-schema/catalogs/json-schema.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/json-schema/catalogs/json-schema.nix b/pkgs/data/json-schema/catalogs/json-schema.nix
index 68defdc0b301..4414381ecf82 100644
--- a/pkgs/data/json-schema/catalogs/json-schema.nix
+++ b/pkgs/data/json-schema/catalogs/json-schema.nix
@@ -6,6 +6,7 @@
 
 newCatalog {
   name = "json-schema";
+  version = "07"; # Using the latest draft version
   displayName = "JSON Schema Metaschemas";
   groups = {
     "JSON Schema" = {
