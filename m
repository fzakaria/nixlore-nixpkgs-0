From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ourgroceries: 1.6.0 -> 1.7.0
Date: Tue, 10 Nov 2026 15:04:54 +0000
Message-ID: <586168.patch.9803760e2758@nixpkgs.nixlore.dev>
In-Reply-To: <586168@nixpkgs.nixlore.dev>
References: <586168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586168/commits/9803760e2758a7ac3e143688e1bcbcd3f63a6326
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ourgroceries/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ourgroceries/default.nix b/pkgs/development/python-modules/ourgroceries/default.nix
index 91c55ff69c2c..d10baff8b67a 100644
--- a/pkgs/development/python-modules/ourgroceries/default.nix
+++ b/pkgs/development/python-modules/ourgroceries/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ourgroceries";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ljmerza";
     repo = "py-our-groceries";
     tag = version;
-    hash = "sha256-s6koCh6udktS/NTp67QpyYjzhSYAn874B8FxeBbp2og=";
+    hash = "sha256-+yBQhgXkS7VZNpIXhGFqad9w3hXbsSzIRJqbuHRqgdw=";
   };
 
   build-system = [ setuptools ];
