From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-mock: 5.2.0.20260518 -> 5.2.0.20261122
Date: Wed, 25 Nov 2026 13:58:31 +0000
Message-ID: <593080.patch.b4b5093ce0f6@nixpkgs.nixlore.dev>
In-Reply-To: <593080@nixpkgs.nixlore.dev>
References: <593080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593080/commits/b4b5093ce0f6ccd4a1d660f7605d6ac7daac87d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-mock/default.nix b/pkgs/development/python-modules/types-mock/default.nix
index b02fa6c23379..1fba76dccea1 100644
--- a/pkgs/development/python-modules/types-mock/default.nix
+++ b/pkgs/development/python-modules/types-mock/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-mock";
-  version = "5.2.0.20260518";
+  version = "5.2.0.20261122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_mock";
     inherit version;
-    hash = "sha256-Sa+cGKrEyqkODh6EN+IWDNiz8SYFPa5kU9ZbOTWQ/Pk=";
+    hash = "sha256-wgpRwUMYFES19BXQZI3od04KsKwhfELcnPTGym8RMz0=";
   };
 
   build-system = [ setuptools ];
