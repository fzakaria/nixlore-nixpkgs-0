From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apprise: 1.13.0 -> 2.1.0
Date: Fri, 06 Nov 2026 09:51:35 +0000
Message-ID: <583950.patch.46cd662e0c86@nixpkgs.nixlore.dev>
In-Reply-To: <583950@nixpkgs.nixlore.dev>
References: <583950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583950/commits/46cd662e0c861e82cc09cc957fb9fcd93ed38668
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/caronc/apprise/releases/tag/v2.1.0
---
 pkgs/development/python-modules/apprise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index 5a6b7dc39a20..e5c3c0f352c7 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apprise";
-  version = "1.13.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-mlaWS/PKAEs+DbmKuKjYf60FHY7bN3vBZtxL6CZmbIE=";
+    hash = "sha256-frRTsx835rJEmbSDIL+dMlA4u7EhbiTqe6r3OwYjQcU=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
