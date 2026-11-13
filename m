From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xz: 0.6.0 -> 0.7.0
Date: Fri, 13 Nov 2026 21:20:23 +0000
Message-ID: <587845.patch.cee5a7b038be@nixpkgs.nixlore.dev>
In-Reply-To: <587845@nixpkgs.nixlore.dev>
References: <587845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587845/commits/cee5a7b038be949a2f6c432a3aea25503772c5d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Rogdham/python-xz/blob/v0.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-xz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xz/default.nix b/pkgs/development/python-modules/python-xz/default.nix
index 810b1ecbf62e..6e5ed2a98627 100644
--- a/pkgs/development/python-modules/python-xz/default.nix
+++ b/pkgs/development/python-modules/python-xz/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "python-xz";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "python_xz";
-    hash = "sha256-yNxRBweZ7p533dndIHoRzJFw6SmFQvgecYcHLg1UNHg=";
+    hash = "sha256-e29VhGEY3tRblOztiSkbA6QoSXIKIMJYZNJzNgBPMaM=";
   };
 
   build-system = [
