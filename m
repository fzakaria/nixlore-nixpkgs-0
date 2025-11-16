From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ppdeep: 20250625 -> 20251115
Date: Sun, 16 Nov 2025 19:52:58 +0000
Message-ID: <462343.patch.f7718a9c24af@nixpkgs.nixlore.dev>
In-Reply-To: <462343@nixpkgs.nixlore.dev>
References: <462343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462343/commits/f7718a9c24afbdd6c4b107870d197ce258507bbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppdeep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppdeep/default.nix b/pkgs/development/python-modules/ppdeep/default.nix
index a29e4e2d498c..23e5d184daaa 100644
--- a/pkgs/development/python-modules/ppdeep/default.nix
+++ b/pkgs/development/python-modules/ppdeep/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "ppdeep";
-  version = "20250625";
+  version = "20251115";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-t9pQ5U7ZvXkyY4K28vUfNxgW8ElaUjPe4jqUafh6Kng=";
+    hash = "sha256-xv21EXsO6/vpGhF7PIn03l0WGnoMGi0wI6BlpnZye3w=";
   };
 
   build-system = [ setuptools ];
