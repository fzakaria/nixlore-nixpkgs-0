From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.pint: 0.25.3 -> 0.26.2
Date: Tue, 17 Nov 2026 09:42:47 +0000
Message-ID: <589427.patch.77dd75c05618@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/77dd75c056184552c638cfc91fe6ae0b59326688
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hgrecco/pint/blob/0.26.2/CHANGES
---
 pkgs/development/python-modules/pint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
index 0b25f06325c7..1d256f01df82 100644
--- a/pkgs/development/python-modules/pint/default.nix
+++ b/pkgs/development/python-modules/pint/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "pint";
-  version = "0.25.3";
+  version = "0.26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hgrecco";
     repo = "pint";
     tag = version;
-    hash = "sha256-l2wbcS2mlamCBXr9KOWmq10WN5pNVH4Iu65UuZ0vQmU=";
+    hash = "sha256-y75u8MweNdYk2v4O6j6thX8zTuJ+60sy9MH3kWegr2c=";
   };
 
   build-system = [
