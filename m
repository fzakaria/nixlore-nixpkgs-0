From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.elasticsearch9: 9.3.0 -> 9.5.1
Date: Wed, 18 Nov 2026 09:40:32 +0000
Message-ID: <589852.patch.d5bb17a44bda@nixpkgs.nixlore.dev>
In-Reply-To: <589852@nixpkgs.nixlore.dev>
References: <589852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589852/commits/d5bb17a44bda4c8866d71cf5ace050563bfcc4d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/elasticsearch-py/releases/tag/v9.5.1
---
 pkgs/development/python-modules/elasticsearch9/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch9/default.nix b/pkgs/development/python-modules/elasticsearch9/default.nix
index fef3fec07c63..6e41d0229c39 100644
--- a/pkgs/development/python-modules/elasticsearch9/default.nix
+++ b/pkgs/development/python-modules/elasticsearch9/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elasticsearch9";
-  version = "9.3.0";
+  version = "9.5.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WPj2PfqPLHXm2HVM6avl0noLL+35OHNW0z9zaKMvAXo=";
+    hash = "sha256-DiBN4JqGxd6Vp7wOYPJuxeCjZbI0s1Nj8AUPfx/Mm+s=";
   };
 
   build-system = [ hatchling ];
