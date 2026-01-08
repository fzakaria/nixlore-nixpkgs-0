From: "Dennis Schridde" <heri@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Thu, 08 Jan 2026 14:00:08 +0000
Message-ID: <478074.patch.b6759cb075e7@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074/commits/b6759cb075e728884d3c89328ea65b7912696ec0
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I could tell there is no change log.  Breaking changes are
listed in https://github.com/raphaelm/python-fints/blob/v5.0.0/docs/upgrading_4_5.rst

Closes: https://github.com/NixOS/nixpkgs/issues/466577
---
 pkgs/development/python-modules/fints/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index ecd12bedf238..ff1fd5cd52a3 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -4,6 +4,7 @@
   setuptools,
   fetchFromGitHub,
   bleach,
+  lxml,
   mt-940,
   requests,
   sepaxml,
@@ -12,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "4.2.4";
+  version = "5.0.0";
   pname = "fints";
   pyproject = true;
 
@@ -20,7 +21,7 @@ buildPythonPackage rec {
     owner = "raphaelm";
     repo = "python-fints";
     tag = "v${version}";
-    hash = "sha256-la5vpWBoZ7hZsAyjjCqHpFfOykDVosI/S9amox1dmzY=";
+    hash = "sha256-ll2+PtcGQiY5nbQTKVetd2ecDBVSXgzWP4Vzzri1Trs=";
   };
 
   pythonRemoveDeps = [ "enum-tools" ];
@@ -29,6 +30,7 @@ buildPythonPackage rec {
 
   dependencies = [
     bleach
+    lxml
     mt-940
     requests
     sepaxml
