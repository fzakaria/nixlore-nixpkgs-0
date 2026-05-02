From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.elasticsearch9: init at 9.3.0
Date: Sat, 02 May 2026 16:41:49 +0000
Message-ID: <515908.patch.c6e47f7bdcf8@nixpkgs.nixlore.dev>
In-Reply-To: <515908@nixpkgs.nixlore.dev>
References: <515908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515908/commits/c6e47f7bdcf85c9b4538dc5d69ffc196235bd46c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official low-level client for Elasticsearch

https://github.com/elasticsearch/elasticsearch-py
---
 pkgs/development/python-modules/elasticsearch9/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                         | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/elasticsearch9/default.nix b/pkgs/development/python-modules/elasticsearch9/default.nix
index 37b73c929cf8..649949de9855 100644
--- a/pkgs/development/python-modules/elasticsearch9/default.nix
+++ b/pkgs/development/python-modules/elasticsearch9/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  anyio
+  anyio,
   buildPythonPackage,
   elastic-transport,
   fetchPypi,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f03e26a4ce5..d3c3a400753b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4954,6 +4954,8 @@ self: super: with self; {
 
   elasticsearch8 = callPackage ../development/python-modules/elasticsearch8 { };
 
+  elasticsearch9 = callPackage ../development/python-modules/elasticsearch9 { };
+
   elasticsearchdsl = self.elasticsearch-dsl;
 
   electrickiwi-api = callPackage ../development/python-modules/electrickiwi-api { };
