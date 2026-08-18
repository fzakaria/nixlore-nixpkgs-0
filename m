From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.azure-mgmt-recoveryservicesbackup: remove msrest
Date: Tue, 18 Aug 2026 09:48:25 +0000
Message-ID: <553855.patch.a413a881874f@nixpkgs.nixlore.dev>
In-Reply-To: <553855@nixpkgs.nixlore.dev>
References: <553855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553855/commits/a413a881874fbdd5b30a2ba6a579e2a539248498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove 'msrest' from the package dependencies.
---
 .../azure-mgmt-recoveryservicesbackup/default.nix               | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix b/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix
index b0ed918d860c..35e17efad796 100644
--- a/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchPypi,
   isodate,
-  msrest,
   setuptools,
 }:
 
@@ -26,7 +25,6 @@ buildPythonPackage (finalAttrs: {
     azure-common
     azure-mgmt-core
     isodate
-    msrest
   ];
 
   # Module has no tests
