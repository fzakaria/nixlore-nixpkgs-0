From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] python313Packages.netbox-contract: 2.3.2 -> 2.4.0
Date: Sun, 10 Aug 2025 09:16:45 +0000
Message-ID: <432472.patch.fdb41f7bf14f@nixpkgs.nixlore.dev>
In-Reply-To: <432472@nixpkgs.nixlore.dev>
References: <432472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432472/commits/fdb41f7bf14fbfb68dbcafcc665a21cdb8328f9e
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/mlebreuil/netbox-contract/releases/tag/v2.4.0
Full changelog: https://github.com/mlebreuil/netbox-contract/compare/v2.3.2...v2.4.0

(cherry picked from commit d3ff75f1dc8b0c05012dbb0d24a68d1b490cd6d6)
---
 pkgs/development/python-modules/netbox-contract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-contract/default.nix b/pkgs/development/python-modules/netbox-contract/default.nix
index db29914c2706..273fccee88d9 100644
--- a/pkgs/development/python-modules/netbox-contract/default.nix
+++ b/pkgs/development/python-modules/netbox-contract/default.nix
@@ -10,7 +10,7 @@
 }:
 buildPythonPackage rec {
   pname = "netbox-contract";
-  version = "2.3.2";
+  version = "2.4.0";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "mlebreuil";
     repo = "netbox-contract";
     tag = "v${version}";
-    hash = "sha256-e3N0m+oj2CMUXwI4dF/tXA+Lz+9+ZlbJAy+zHoRDNtw=";
+    hash = "sha256-duA53cuJ3q6CRp239xNMXQhGZHGn7IBIGNLoxt7hZh8=";
   };
 
   build-system = [ setuptools ];
