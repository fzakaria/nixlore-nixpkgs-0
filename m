From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lazr-config: pin setuptools
Date: Wed, 15 Jul 2026 14:56:19 +0000
Message-ID: <542261.patch.a4cc46d2ffaf@nixpkgs.nixlore.dev>
In-Reply-To: <542261@nixpkgs.nixlore.dev>
References: <542261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542261/commits/a4cc46d2ffafb4c3ee3935cc654eac08f6cf4a05
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has done this for lazr.delegates so I'd expect them to do the
same thing here.
---
 pkgs/development/python-modules/lazr-config/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazr-config/default.nix b/pkgs/development/python-modules/lazr-config/default.nix
index acde7d6b1c34..f510a34cc464 100644
--- a/pkgs/development/python-modules/lazr-config/default.nix
+++ b/pkgs/development/python-modules/lazr-config/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchgit,
-  setuptools,
+  setuptools_80,
   lazr-delegates,
   zope-interface,
   pytestCheckHook,
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-eYJY4JRoqTMG4j1jyiYrI8xEKdJ+wQYVVU/6OqVIodk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   dependencies = [
     lazr-delegates
