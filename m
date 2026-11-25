From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.darabonba-core: 1.0.10 -> 1.0.11
Date: Wed, 25 Nov 2026 11:35:03 +0000
Message-ID: <593003.patch.891ceacf36de@nixpkgs.nixlore.dev>
In-Reply-To: <593003@nixpkgs.nixlore.dev>
References: <593003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593003/commits/891ceacf36dec84d7d95b8e21b7ad0cbcad43523
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aliyun/tea-python/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/darabonba-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/darabonba-core/default.nix b/pkgs/development/python-modules/darabonba-core/default.nix
index 88a9c33873ec..7d5c48e2772c 100644
--- a/pkgs/development/python-modules/darabonba-core/default.nix
+++ b/pkgs/development/python-modules/darabonba-core/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "darabonba-core";
-  version = "1.0.10";
+  version = "1.0.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "darabonba_core";
     inherit (finalAttrs) version;
-    hash = "sha256-zvERCIF+NA4EvPopnVAspPf8kiF1pFrRIslYHcgEPFQ=";
+    hash = "sha256-j/0ld+vYVBXA9irmldp3h8E9r4A4WItRnpXngs4lkYM=";
   };
 
   build-system = [ setuptools ];
