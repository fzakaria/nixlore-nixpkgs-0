From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.atpublic: 5.0 -> 9.0.0
Date: Tue, 17 Nov 2026 09:42:28 +0000
Message-ID: <589427.patch.099642914f66@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/099642914f662d3e68ea89056f5999e49de544cf
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/warsaw/public/-/blob/9.0.0/docs/NEWS.rst
---
 pkgs/development/python-modules/atpublic/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
index 6deb20ca96cc..3c086bc66e21 100644
--- a/pkgs/development/python-modules/atpublic/default.nix
+++ b/pkgs/development/python-modules/atpublic/default.nix
@@ -9,16 +9,18 @@
 
 buildPythonPackage rec {
   pname = "atpublic";
-  version = "5.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
-    owner = "warsaw";
+    owner = "flufl";
     repo = "public";
     tag = version;
-    hash = "sha256-cqum+4hREu0jO9iFoUUzfzn597BoMAhG+aanwnh8hb8=";
+    hash = "sha256-jYRm+5aN2wFrd6MeIeWoREpnbZt2n58vn9A2buzVuFM=";
   };
 
+  sourceRoot = "${src.name}/packages/atpublic";
+
   build-system = [ hatchling ];
 
   nativeCheckInputs = [
