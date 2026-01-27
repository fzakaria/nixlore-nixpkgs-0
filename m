From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.cpe-search: 0.1.7 -> 0.1.9
Date: Tue, 27 Jan 2026 10:53:41 +0000
Message-ID: <484343.patch.f7709810bf55@nixpkgs.nixlore.dev>
In-Reply-To: <484343@nixpkgs.nixlore.dev>
References: <484343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484343/commits/f7709810bf556d8e9d793e93c49e6219501d8fd1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ra1nb0rn/cpe_search/blob/v0.1.9/CHANGELOG.md
---
 pkgs/development/python-modules/cpe-search/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpe-search/default.nix b/pkgs/development/python-modules/cpe-search/default.nix
index d514f42e084c..68e4de6a14f8 100644
--- a/pkgs/development/python-modules/cpe-search/default.nix
+++ b/pkgs/development/python-modules/cpe-search/default.nix
@@ -7,19 +7,20 @@
   hatchling,
   mariadb,
   requests,
+  tqdm,
   ujson,
 }:
 
 buildPythonPackage rec {
   pname = "cpe-search";
-  version = "0.1.7";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ra1nb0rn";
     repo = "cpe_search";
     tag = "v${version}";
-    hash = "sha256-gCWKVSVDJNspRwDzHi7+vUETGErWYs3jlpsqkOqSY4I=";
+    hash = "sha256-Joo95w5fql9dkBe+tz6MfOWEp1dbJEv6gBdv4HgGq/w=";
   };
 
   build-system = [ hatchling ];
@@ -28,6 +29,7 @@ buildPythonPackage rec {
     aiohttp
     aiolimiter
     requests
+    tqdm
     ujson
   ];
 
@@ -37,6 +39,7 @@ buildPythonPackage rec {
       aiolimiter
       mariadb
       requests
+      tqdm
       ujson
     ];
     mariadb = [
