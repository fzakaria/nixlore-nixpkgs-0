From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.darabonba-core: 1.0.9 -> 1.0.10
Date: Thu, 05 Nov 2026 00:41:11 +0000
Message-ID: <583398.patch.23b7b941e301@nixpkgs.nixlore.dev>
In-Reply-To: <583398@nixpkgs.nixlore.dev>
References: <583398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583398/commits/23b7b941e3013a0d6b41c85318f34212eeed3183
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aliyun/tea-python/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/darabonba-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/darabonba-core/default.nix b/pkgs/development/python-modules/darabonba-core/default.nix
index 5a4a16476fb5..ff257e87a14e 100644
--- a/pkgs/development/python-modules/darabonba-core/default.nix
+++ b/pkgs/development/python-modules/darabonba-core/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "darabonba-core";
-  version = "1.0.9";
+  version = "1.0.10";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "darabonba_core";
     inherit (finalAttrs) version;
-    hash = "sha256-ECbJZbTCtI+JmV6trXq3gKA5WYEsj43kZw60TEjlsXk=";
+    hash = "sha256-zvERCIF+NA4EvPopnVAspPf8kiF1pFrRIslYHcgEPFQ=";
   };
 
   build-system = [ setuptools ];
