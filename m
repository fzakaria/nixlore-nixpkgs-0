From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] elasticsearch-curator: 8.0.21 -> 9.0.0
Date: Wed, 18 Nov 2026 09:40:33 +0000
Message-ID: <589852.patch.37ebc9fdd437@nixpkgs.nixlore.dev>
In-Reply-To: <589852@nixpkgs.nixlore.dev>
References: <589852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589852/commits/37ebc9fdd43792fc92d0d71b638fef96a37cc3d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/curator/releases/tag/v9.0.0
---
 pkgs/by-name/el/elasticsearch-curator/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/el/elasticsearch-curator/package.nix b/pkgs/by-name/el/elasticsearch-curator/package.nix
index 9073be603cc0..74e839b3abc2 100644
--- a/pkgs/by-name/el/elasticsearch-curator/package.nix
+++ b/pkgs/by-name/el/elasticsearch-curator/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "elasticsearch-curator";
-  version = "8.0.21";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "curator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yVOZBz4AJNjmpxRp3t03KwDzp/3W8uJiHwuSRJbfLvk=";
+    hash = "sha256-tNdr9aHUFN2bQF3Gtl/LuCK34XC0UmfE1AZDJJ0J928=";
   };
 
   pythonRelaxDeps = [ "es-client" ];
@@ -27,8 +27,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     certifi
     click
     ecs-logging
-    elasticsearch8
-    es-client_8
+    elasticsearch9
+    es-client
     pyyaml
     six
     voluptuous
